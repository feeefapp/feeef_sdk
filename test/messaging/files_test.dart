// Inbox files: sent in parts, resumed after a cut, retried part by part (no network).
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:feeef/feeef.dart';
import 'package:test/test.dart';

/// A server that keeps the parts it got; [refuse] decides which requests fail.
class _Server {
  _Server(this.size) {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (o, handler) {
          calls.add('${o.method} ${o.path.split('/messaging/').last}');
          final failure = refuse?.call(o);
          if (failure != null) return handler.reject(failure);
          final part = int.tryParse(o.path.split('/parts/').last);
          if (o.method == 'PUT') parts[part!] = o.data as Uint8List;
          handler.resolve(
            Response(
              requestOptions: o,
              statusCode: 200,
              data: o.path.endsWith('/complete')
                  ? {'id': 'med_1', 'kind': 'document'}
                  : {'id': 'mup_1', 'size': size, 'part_size': partSize, 'missing': missing},
            ),
          );
        },
      ),
    );
  }

  final int size;
  static const partSize = 4;
  final dio = Dio(BaseOptions(baseUrl: 'https://feeef.test/v1'));
  final calls = <String>[];
  final parts = <int, Uint8List>{};
  DioException? Function(RequestOptions)? refuse;

  List<int> get missing => [
    for (var i = 0; i < (size / partSize).ceil(); i++)
      if (!parts.containsKey(i)) i,
  ];

  Uint8List get file => Uint8List.fromList([
    for (var i = 0; i < parts.length; i++) ...parts[i]!,
  ]);
}

DioException _cut(RequestOptions o, [int? status]) => DioException(
  requestOptions: o,
  type: status == null ? DioExceptionType.connectionError : DioExceptionType.badResponse,
  response: status == null ? null : Response(requestOptions: o, statusCode: status),
);

void main() {
  final bytes = Uint8List.fromList([for (var i = 0; i < 18; i++) i]);

  ResumableUpload upload(_Server server, [void Function(double)? onProgress]) => ResumableUpload(
    MessagingRepository(client: server.dio).files,
    storeId: 's1',
    kind: 'document',
    size: bytes.length,
    read: (start, end) async => Uint8List.sublistView(bytes, start, end),
    onProgress: onProgress,
    retryDelay: Duration.zero,
  );

  test('every part is sent once and the file is completed', () async {
    final server = _Server(bytes.length);
    final seen = <double>[];
    final media = await upload(server, seen.add).run();
    expect(media['id'], 'med_1');
    expect(server.file, bytes);
    expect(server.calls.where((c) => c.startsWith('PUT')), hasLength(5));
    expect(seen.first, 0);
    expect(seen.last, 1);
  });

  test('a passing failure costs one part', () async {
    final server = _Server(bytes.length);
    var cuts = 2;
    server.refuse = (o) => o.path.endsWith('/parts/2') && cuts-- > 0 ? _cut(o) : null;
    await upload(server).run();
    expect(server.file, bytes);
    expect(server.calls.where((c) => c.startsWith('PUT')), hasLength(7));
  });

  test('after a failure, run again sends only the rest', () async {
    final server = _Server(bytes.length);
    server.refuse = (o) => o.path.endsWith('/parts/3') ? _cut(o) : null;
    final sending = upload(server);
    await expectLater(sending.run(), throwsA(isA<DioException>()));
    final had = server.parts.length;
    server
      ..refuse = null
      ..calls.clear();
    await sending.run();
    expect(server.file, bytes);
    expect(server.calls.first, 'GET uploads/mup_1');
    expect(server.calls.where((c) => c.startsWith('PUT')), hasLength(5 - had));
  });

  test('a refusal is not retried; cancel forgets the upload', () async {
    final server = _Server(bytes.length);
    server.refuse = (o) => o.path.endsWith('/complete') ? _cut(o, 422) : null;
    final sending = upload(server);
    await expectLater(sending.run(), throwsA(isA<DioException>()));
    expect(server.calls.where((c) => c.endsWith('/complete')), hasLength(1));
    await sending.cancel();
    expect(server.calls.last, 'DELETE uploads/mup_1');
  });
}
