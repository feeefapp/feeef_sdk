import 'package:dio/dio.dart';
import 'package:feeef/ai/workflow_intents.dart';
import 'package:feeef/core/feeef_storage.dart';
import 'package:test/test.dart';

class _CountingStorage implements FeeefStorage {
  int calls = 0;
  @override
  Future<String?> get(String key) async {
    calls++;
    return null;
  }

  @override
  Future<void> set(String key, String value) async => calls++;
  @override
  Future<void> remove(String key) async => calls++;
}

/// An object whose JSON encoding is observable: a plain API response must never be encoded.
class _Tripwire {
  static int encoded = 0;
  Object toJson() {
    encoded++;
    return {};
  }
}

void main() {
  test('a plain API response passes through without being re-encoded or touching storage', () async {
    final storage = _CountingStorage();
    final i = CloudAiWorkflowIntents(storage: storage, accountId: () => 'u1');
    _Tripwire.encoded = 0;
    final res = Response(
      requestOptions: RequestOptions(path: '/stores/abc/orders', method: 'GET'),
      data: {
        'data': [_Tripwire(), _Tripwire()],
        'id': 'x',
        'status': 'completed',
      },
      statusCode: 200,
    );
    final out = await _run(i, res);
    expect(identical(out, res), isTrue);
    expect(
      _Tripwire.encoded,
      0,
      reason: 'the whole payload was serialized for nothing',
    );
    expect(storage.calls, 0);
  });

  test('an AI response is still processed', () async {
    final storage = _CountingStorage();
    final i = CloudAiWorkflowIntents(storage: storage, accountId: () => 'u1');
    _Tripwire.encoded = 0;
    final res = Response(
      requestOptions: RequestOptions(
        path: '/ai/text/product-draft',
        method: 'POST',
      ),
      data: {'result': _Tripwire()},
      statusCode: 200,
    );
    await _run(i, res);
    expect(_Tripwire.encoded, greaterThan(0));
  });
}

Future<Response> _run(CloudAiWorkflowIntents i, Response r) async {
  final h = ResponseInterceptorHandler();
  i.onResponse(r, h);
  final state = await h.future;
  return state.data as Response;
}
