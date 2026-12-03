import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:feeef/lab/lab.dart';
import 'package:test/test.dart';

/// Answers every request with a ticket, and keeps what it was sent.
class _Server implements HttpClientAdapter {
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    return ResponseBody.fromString(
      jsonEncode({'id': 'session-1', 'ticket': 'one-use'}),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  late _Server server;
  late LabVoiceApi api;

  setUp(() {
    server = _Server();
    api = LabVoiceApi(
      LabHttp(
        Dio(BaseOptions(baseUrl: 'https://api.test'))
          ..httpClientAdapter = server,
      ),
    );
  });

  // The backend's `admitDictation` refuses anything else with "A voice-input request key is
  // required." before it ever reaches Feeef Cloud.
  final accepted = RegExp(r'^[\w-]{16,100}$');

  test(
    'a live session start carries the idempotency key the server asks for',
    () async {
      final ticket = await api.liveSession({'model': 'auto'});
      expect(ticket['ticket'], 'one-use');
      final request = server.requests.single;
      expect(request.method, 'POST');
      expect(request.path, '/lab/voice/api/ai/live-sessions');
      expect(request.data, {'model': 'auto'});
      expect(request.headers['Idempotency-Key'], matches(accepted));
    },
  );

  test('every start takes a fresh key, so a second recording is not the first one again', () async {
    await api.liveSession({'model': 'auto'});
    await api.liveSession({'model': 'auto'});
    final keys = [
      for (final r in server.requests) r.headers['Idempotency-Key'],
    ];
    expect(keys.toSet(), hasLength(2));
  });

  test('a caller repeating the very same start can pass its key', () async {
    await api.liveSession({'model': 'auto'}, key: 'repeat-this-start-0001');
    expect(
      server.requests.single.headers['Idempotency-Key'],
      'repeat-this-start-0001',
    );
  });

  test(
    'finishing a session sends no key: the server keys it by the session id',
    () async {
      await api.finishLiveSession('session-1');
      final request = server.requests.single;
      expect(request.path, '/lab/voice/api/ai/live-sessions/session-1/finish');
      expect(request.headers.containsKey('Idempotency-Key'), isFalse);
    },
  );
}
