import 'package:dio/dio.dart';

/// Endpoints that sign someone in: they never need the previous session.
final _publicSignInPath = RegExp(
  r'(/users/auth/(signin|signup|reset-password|code/consume|code/inspect)'
  r'|/passkeys/authenticate/(start|finish)'
  r'|/social/(google|github|apple|facebook)/callback)$',
);

/// Drops a leftover `Authorization` header from sign-in requests. A stale
/// impersonation or limited token would otherwise get the sign-in refused (403).
/// The client's default headers are untouched.
class PublicSignInInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (_publicSignInPath.hasMatch(options.uri.path)) {
      options.headers.removeWhere((k, _) => k.toLowerCase() == 'authorization');
    }
    handler.next(options);
  }
}
