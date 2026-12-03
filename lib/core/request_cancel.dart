import 'dart:async';

import 'package:dio/dio.dart';

/// Cancels whatever API calls a block of code starts, without threading a `CancelToken` through
/// every repository `list(...)` override.
///
/// ```dart
/// final token = CancelToken();
/// await RequestCancelScope.run(token, () => ff.stores.list());
/// token.cancel(); // from a dispose(), or when a newer request supersedes this one
/// ```
///
/// A stale or abandoned request otherwise keeps its connection until it answers or times out; on
/// the web a browser allows only ~6 per host, so a few hung list loads starve every other call.
abstract final class RequestCancelScope {
  static const _key = #feeefRequestCancelToken;

  /// Runs [body]; every request it starts (that sets no token of its own) uses [token].
  static Future<T> run<T>(CancelToken token, Future<T> Function() body) =>
      runZoned(body, zoneValues: {_key: token});

  static CancelToken? get current => Zone.current[_key] as CancelToken?;
}

/// Attaches the zone's [RequestCancelScope] token to requests that have none.
class ZoneCancelInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.cancelToken ??= RequestCancelScope.current;
    handler.next(options);
  }
}
