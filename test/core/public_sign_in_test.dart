import 'package:dio/dio.dart';
import 'package:feeef/core/public_sign_in.dart';
import 'package:test/test.dart';

void main() {
  Future<bool> sendsToken(String path) async {
    late bool sent;
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test/v1'))
      ..options.headers['Authorization'] = 'Bearer old'
      ..interceptors.add(PublicSignInInterceptor())
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (o, h) {
            sent = o.headers.containsKey('Authorization');
            h.resolve(Response(requestOptions: o));
          },
        ),
      );
    await dio.post(path);
    expect(dio.options.headers['Authorization'], 'Bearer old');
    return sent;
  }

  test('sign-in requests drop the old token', () async {
    for (final path in [
      '/users/auth/signin',
      '/users/auth/signup',
      '/users/auth/code/consume',
      '/passkeys/authenticate/finish',
      '/social/apple/callback',
    ]) {
      expect(await sendsToken(path), isFalse, reason: path);
    }
  });

  test('signed-in requests keep it', () async {
    for (final path in [
      '/users/auth',
      '/users/auth/code',
      '/passkeys/register/finish',
      '/social/google/link/callback',
    ]) {
      expect(await sendsToken(path), isTrue, reason: path);
    }
  });
}
