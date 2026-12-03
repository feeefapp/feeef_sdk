import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:feeef/feeef.dart';
import 'package:test/test.dart';

void main() {
  late HttpServer server;
  final open = <HttpRequest>[];
  var closedByClient = 0;

  setUpAll(() async {
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((req) async {
      open.add(req); // never answer: a hung request
      // Own the raw socket so the client hanging up is observable.
      final socket = await req.response.detachSocket(writeHeaders: false);
      socket.listen((_) {}, onDone: () => closedByClient++, onError: (_) {});
    });
  });
  tearDownAll(() => server.close(force: true));

  test(
    'a request started inside a scope is cancelled with its token',
    () async {
      final dio = Dio(BaseOptions(baseUrl: 'http://127.0.0.1:${server.port}'))
        ..interceptors.add(ZoneCancelInterceptor());
      final token = CancelToken();
      final call = RequestCancelScope.run(token, () => dio.get('/stores'));
      final failure = expectLater(
        call,
        throwsA(
          isA<DioException>().having(
            (e) => e.type,
            'type',
            DioExceptionType.cancel,
          ),
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 150));
      expect(
        open,
        hasLength(1),
        reason: 'the request reached the server and hung',
      );
      token.cancel('superseded');
      await failure.timeout(const Duration(seconds: 2));
      await Future<void>.delayed(const Duration(milliseconds: 200));
      expect(
        closedByClient,
        greaterThanOrEqualTo(1),
        reason:
            'the connection is released, not held until the receive timeout',
      );
    },
  );

  test('a request with its own token is not touched by the scope', () async {
    final dio = Dio(BaseOptions(baseUrl: 'http://127.0.0.1:${server.port}'))
      ..interceptors.add(ZoneCancelInterceptor());
    final own = CancelToken();
    final scope = CancelToken();
    final r = RequestCancelScope.run(
      scope,
      () => dio
          .get('/x', cancelToken: own)
          .then((_) => 'done', onError: (Object e) => 'cancelled-by-own'),
    );
    await Future<void>.delayed(const Duration(milliseconds: 100));
    scope.cancel(); // must not cancel the request that has its own token
    await Future<void>.delayed(const Duration(milliseconds: 100));
    var settled = false;
    unawaited(r.then((_) => settled = true));
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(settled, isFalse, reason: 'scope token must not cancel it');
    own.cancel();
    expect(await r.timeout(const Duration(seconds: 2)), 'cancelled-by-own');
    expect(RequestCancelScope.current, isNull);
  });
}
