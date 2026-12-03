import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:feeef/lab/lab.dart';
import 'package:test/test.dart';

/// Answers every request with the JSON it was given, and keeps what it was sent.
class _Server implements HttpClientAdapter {
  _Server(this.reply);
  Object reply;
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    return ResponseBody.fromString(
      jsonEncode(reply),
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
    server = _Server({'line': '  Twelve orders are waiting.  '});
    api = LabChatApi(
      LabHttp(
        Dio(BaseOptions(baseUrl: 'https://api.test'))
          ..httpClientAdapter = server,
      ),
    );
  });

  test('asks the conversation for the spoken line of an answer', () async {
    final line = await api.talkLine(
      'cnv_1',
      question: 'show pending orders',
      answer: '| # | status |',
      locale: 'en',
    );
    expect(line, 'Twelve orders are waiting.');
    final request = server.requests.single;
    expect(request.method, 'POST');
    expect(request.path, '/lab/chat/api/conversations/cnv_1/talk');
    expect(request.data, {
      'question': 'show pending orders',
      'answer': '| # | status |',
      'locale': 'en',
    });
  });

  test('no line from the server means "say the plain words yourself"', () async {
    for (final reply in [
      {'line': null},
      {'line': '   '},
      <String, Object?>{},
      {'line': 12},
    ]) {
      server.reply = reply;
      expect(
        await api.talkLine('cnv_1', question: 'q', answer: 'a', locale: 'ar'),
        isNull,
      );
    }
  });

  test('a talk turn can ask for the talk capability', () {
    const input = LabSendInput(capabilities: ['image', 'app', 'talk']);
    expect(input.toJson()['capabilities'], ['image', 'app', 'talk']);
  });
}
