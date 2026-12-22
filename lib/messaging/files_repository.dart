/// Files of the inbox (`ff.messaging.files`): sent in parts of 512 KB, several at once, so a cut
/// connection costs one part and an upload goes on where it stopped; read back by their id.
library;

import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:dio/dio.dart';

/// Where an upload stands, as the server knows it.
class FileUpload {
  const FileUpload({
    required this.id,
    required this.size,
    required this.partSize,
    required this.missing,
  });

  /// `mup_…`
  final String id;
  final int size;

  /// Bytes of each part; the last one is what remains.
  final int partSize;

  /// Parts the server does not have yet, from 0.
  final List<int> missing;

  int lengthOf(int part) => math.min(partSize, size - part * partSize);

  factory FileUpload.fromJson(Map<String, dynamic> json) => FileUpload(
    id: '${json['id']}',
    size: (json['size'] as num).toInt(),
    partSize: (json['part_size'] as num).toInt(),
    missing: [
      for (final p in (json['missing'] as List? ?? const []))
        (p as num).toInt(),
    ],
  );
}

/// A file being sent. [run] sends what is missing and completes it; after a failure, [run] again
/// sends only the rest. [cancel] stops it and forgets it on the server.
class ResumableUpload {
  ResumableUpload(
    this._files, {
    required this.storeId,
    required this.kind,
    required this.size,
    required this.read,
    this.filename,
    this.onProgress,
    this.retryDelay = const Duration(seconds: 1),
  });

  static const _parallel = 3;
  static const _tries = 5;

  final MessagingFilesRepository _files;
  final String storeId, kind;
  final String? filename;
  final int size;

  /// The bytes from `start` up to `end` (a slice of memory, or a read of the disk).
  final Future<Uint8List> Function(int start, int end) read;

  /// 0 to 1, as the parts leave.
  final void Function(double progress)? onProgress;

  /// Wait before a failed part is tried again; doubles each time.
  final Duration retryDelay;

  String? _id;
  CancelToken _cancel = CancelToken();
  bool _cancelled = false;

  /// The stored file's Cloud JSON (`{id: med_…, kind, mime_type, info…}`).
  Future<Map<String, dynamic>> run() async {
    if (_cancel.isCancelled && !_cancelled) _cancel = CancelToken();
    final cancel = _cancel;
    final known = _id;
    final upload = known == null
        ? await _files.create(
            storeId,
            kind: kind,
            size: size,
            filename: filename,
            cancelToken: cancel,
          )
        : await _files.state(storeId, known, cancelToken: cancel);
    _id = upload.id;
    final queue = [...upload.missing];
    var done =
        size - queue.fold<int>(0, (sum, part) => sum + upload.lengthOf(part));
    final moving = <int, int>{};
    void report() {
      final sent = done + moving.values.fold<int>(0, (a, b) => a + b);
      onProgress?.call(size == 0 ? 1 : (sent / size).clamp(0, 1).toDouble());
    }

    Future<void> lane() async {
      while (queue.isNotEmpty) {
        final part = queue.removeAt(0);
        final start = part * upload.partSize;
        final bytes = await read(start, start + upload.lengthOf(part));
        await _retrying(
          () => _files.putPart(
            storeId,
            upload.id,
            part,
            bytes,
            cancelToken: cancel,
            onSendProgress: (sent, _) {
              moving[part] = math.min(sent, bytes.length);
              report();
            },
          ),
        );
        moving.remove(part);
        done += bytes.length;
        report();
      }
    }

    report();
    try {
      await Future.wait([
        for (var i = 0; i < _parallel; i++) lane(),
      ], eagerError: true);
    } catch (_) {
      // One lane gave up: the others stop too, so a later [run] is the only one sending.
      if (!cancel.isCancelled) cancel.cancel();
      rethrow;
    }
    return _retrying(
      () => _files.complete(storeId, upload.id, cancelToken: cancel),
    );
  }

  Future<T> _retrying<T>(Future<T> Function() call) async {
    for (var attempt = 1; ; attempt++) {
      try {
        return await call();
      } on DioException catch (e) {
        final status = e.response?.statusCode;
        final passing = status == null || status == 429 || status >= 500;
        if (CancelToken.isCancel(e) || !passing || attempt == _tries) rethrow;
        await Future<void>.delayed(retryDelay * (1 << (attempt - 1)));
        if (_cancel.isCancelled) rethrow;
      }
    }
  }

  Future<void> cancel() async {
    _cancelled = true;
    _cancel.cancel();
    final id = _id;
    if (id == null) return;
    try {
      await _files.discard(storeId, id);
    } catch (_) {
      // The server forgets it by itself after two days.
    }
  }
}

/// `ff.messaging.files`.
class MessagingFilesRepository {
  MessagingFilesRepository(this.client);

  final Dio client;

  String _base(String storeId) =>
      '/stores/${Uri.encodeComponent(storeId)}/messaging';

  String _upload(String storeId, String id) =>
      '${_base(storeId)}/uploads/${Uri.encodeComponent(id)}';

  Future<FileUpload> create(
    String storeId, {
    required String kind,
    required int size,
    String? filename,
    CancelToken? cancelToken,
  }) async {
    final res = await client.post(
      '${_base(storeId)}/uploads',
      data: {'kind': kind, 'size': size, 'filename': ?filename},
      cancelToken: cancelToken,
    );
    return FileUpload.fromJson(Map<String, dynamic>.from(res.data as Map));
  }

  Future<FileUpload> state(
    String storeId,
    String id, {
    CancelToken? cancelToken,
  }) async {
    final res = await client.get(
      _upload(storeId, id),
      cancelToken: cancelToken,
    );
    return FileUpload.fromJson(Map<String, dynamic>.from(res.data as Map));
  }

  Future<void> putPart(
    String storeId,
    String id,
    int part,
    Uint8List bytes, {
    CancelToken? cancelToken,
    void Function(int sent, int total)? onSendProgress,
  }) async {
    await client.put(
      '${_upload(storeId, id)}/parts/$part',
      data: bytes,
      options: Options(contentType: 'application/octet-stream'),
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
    );
  }

  /// The stored file (`med_…`): checked, and made what the platforms take (a voice note becomes
  /// OGG/Opus with its waveform).
  Future<Map<String, dynamic>> complete(
    String storeId,
    String id, {
    CancelToken? cancelToken,
  }) async {
    final res = await client.post(
      '${_upload(storeId, id)}/complete',
      cancelToken: cancelToken,
    );
    return Map<String, dynamic>.from(res.data as Map);
  }

  Future<void> discard(String storeId, String id) async {
    await client.delete(_upload(storeId, id));
  }

  /// The bytes of a file of a message (`content.media`). [caf] repackages a voice note for
  /// Apple's players, which do not read OGG.
  Future<Uint8List> read(
    String storeId,
    String mediaId, {
    bool caf = false,
    CancelToken? cancelToken,
    void Function(int received, int total)? onReceiveProgress,
  }) async {
    final res = await client.get<List<int>>(
      '${_base(storeId)}/media/${Uri.encodeComponent(mediaId)}/content',
      queryParameters: {if (caf) 'as': 'caf'},
      options: Options(responseType: ResponseType.bytes),
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
    );
    final data = res.data ?? const <int>[];
    return data is Uint8List ? data : Uint8List.fromList(data);
  }
}
