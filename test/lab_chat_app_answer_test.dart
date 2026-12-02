import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:feeef/lab/lab.dart';
import 'package:test/test.dart';

/// Answers every request with a running run, and keeps what it was sent.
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
      jsonEncode({'status': 'running'}),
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
  late LabChatApi api;

  setUp(() {
    server = _Server();
    api = LabChatApi(
      LabHttp(
        Dio(BaseOptions(baseUrl: 'https://api.test'))
          ..httpClientAdapter = server,
      ),
    );
  });

  test(
    'an app answer goes to the run\'s app endpoint, with the result only',
    () async {
      final result = await api.answerApp(
        'run_1',
        'inp_a',
        output: {'ok': true, 'screen': 'Orders list'},
      );
      expect(result['status'], 'running');
      final request = server.requests.single;
      expect(request.method, 'POST');
      expect(request.path, '/lab/chat/api/runs/run_1/app');
      expect(request.data, {
        'input_id': 'inp_a',
        'output': {'ok': true, 'screen': 'Orders list'},
      });
    },
  );

  test('a failure goes as one error line and no output', () async {
    await api.answerApp('run_1', 'inp_a', error: 'Unknown destination.');
    expect(server.requests.single.data, {
      'input_id': 'inp_a',
      'error': 'Unknown destination.',
    });
  });

  test('an error wins when both are given, so a failed call never looks like success', () async {
    await api.answerApp(
      'run_1',
      'inp_a',
      output: {'ok': true},
      error: 'It did not open.',
    );
    expect(server.requests.single.data, {
      'input_id': 'inp_a',
      'error': 'It did not open.',
    });
  });

  test(
    'with nothing to say the answer is an empty result, not a missing one',
    () async {
      await api.answerApp('run_1', 'inp_a');
      expect(server.requests.single.data, {'input_id': 'inp_a', 'output': {}});
    },
  );
}
