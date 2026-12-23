// Team inbox SDK: the requests `ff.messaging.{conversations,notes,contacts,messages,batch}` send
// (no network) and how the answers parse. Contract: backend `inbox_controller.ts`.
import 'package:dio/dio.dart';
import 'package:feeef/feeef.dart';
import 'package:feeef/interfaces/embadded/confermer_permissions.dart';
import 'package:feeef/interfaces/embadded/messaging_integration.dart';
import 'package:test/test.dart';

class _Recorder {
  _Recorder(this.respond) {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          calls.add(options);
          handler.resolve(
            Response(
              requestOptions: options,
              data: respond(options),
              statusCode: 200,
            ),
          );
        },
      ),
    );
  }

  final dynamic Function(RequestOptions) respond;
  final calls = <RequestOptions>[];
  final dio = Dio(BaseOptions(baseUrl: 'https://feeef.test/v1'));
  late final messaging = MessagingRepository(client: dio);
  String row(int i) => '${calls[i].method} ${calls[i].path}';
}

const _thread = {
  'id': 'cvs_1',
  'contact': 'ctc_1',
  'contact_profile': {'name': 'Amine', 'phone': '+213555123456'},
  'status': 'open',
  'assignee': 'user:7',
  'labels': ['vip'],
  'refs': ['order:o1'],
  'account': {
    'id': 'snd_1',
    'kind': 'whatsapp_business',
    'name': 'Feeef shop',
    'address': '+213770000000',
  },
  'channel': 'whatsapp',
  'window_expires_at': '2026-12-18T20:00:00Z',
  'can_send': {
    'free_text': true,
    'until': '2026-12-18T20:00:00Z',
    'content': ['text', 'image'],
    'reason': null,
  },
  'last_message': {'id': 'mmsg_1', 'direction': 'inbound', 'preview': 'salam'},
  'unread_inbound': 2,
  'revision': 4,
};

void main() {
  group('new conversation', () {
    test('lookup returns the thread or null on 404; start posts the allowlisted body', () async {
      var missing = false;
      final dio = Dio(BaseOptions(baseUrl: 'https://feeef.test/v1'));
      final calls = <RequestOptions>[];
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            calls.add(options);
            if (missing && options.path.endsWith('/lookup')) {
              handler.reject(
                DioException(
                  requestOptions: options,
                  response: Response(requestOptions: options, statusCode: 404),
                  type: DioExceptionType.badResponse,
                ),
              );
              return;
            }
            handler.resolve(
              Response(
                requestOptions: options,
                statusCode: 200,
                data: options.method == 'POST'
                    ? {'id': 'mmsg_1', 'conversation': 'cvs_9', 'status': 'queued'}
                    : _thread,
              ),
            );
          },
        ),
      );
      final conversations = MessagingRepository(client: dio).conversations;
      final found = await conversations.lookup('s1', account: 'snd_1', phone: '0555123456');
      expect(found?.id, 'cvs_1');
      expect(calls[0].path, '/stores/s1/messaging/conversations/lookup');
      expect(calls[0].queryParameters, {'account': 'snd_1', 'phone': '0555123456'});
      missing = true;
      expect(await conversations.lookup('s1', account: 'snd_1', phone: '0555'), isNull);

      final sent = await conversations.start(
        's1',
        account: 'snd_1',
        to: '0555123456',
        content: {'type': 'text', 'body': 'hi'},
        contactName: 'Amine',
        idempotencyKey: 'start-12345678',
      );
      expect(sent.conversation, 'cvs_9');
      final post = calls.last;
      expect('${post.method} ${post.path}', 'POST /stores/s1/messaging/messages');
      expect(post.headers['Idempotency-Key'], 'start-12345678');
      expect(post.data, {
        'account': 'snd_1',
        'to': '0555123456',
        'content': {'type': 'text', 'body': 'hi'},
        'contact_name': 'Amine',
      });
    });
  });

  group('conversations', () {
    test('list sends comma lists and skips empty values; parses rows and embedded orders', () async {
      final r = _Recorder(
        (_) => {
          'object': 'list',
          'data': [_thread],
          'next_cursor': 'abc',
          'embedded': {
            'orders': {
              'o1': {
                'id': 'o1',
                'customerName': 'Amine',
                'total': '1500',
                'room': 'open',
              },
            },
          },
        },
      );
      final page = await r.messaging.conversations.list(
        's1',
        status: ['open', 'pending'],
        unassigned: false,
        windowOpen: true,
        q: '',
        ref: ['order:o1'],
        limit: 20,
      );
      expect(r.row(0), 'GET /stores/s1/messaging/conversations');
      expect(r.calls[0].queryParameters, {
        'status': 'open,pending',
        'unassigned': false,
        'window_open': true,
        'ref': 'order:o1',
        'limit': 20,
      });
      expect(page.hasMore, isTrue);
      final c = page.data.single;
      expect(c.assigneeUserId, '7');
      expect(c.contactName, 'Amine');
      expect(c.account.id, 'snd_1');
      expect(c.account.kind, AccountKind.whatsappBusiness);
      expect(c.account.name, 'Feeef shop');
      expect(c.account.address, '+213770000000');
      expect(c.channel, 'whatsapp');
      expect(c.windowExpiresAt, DateTime.utc(2026, 12, 18, 20));
      expect(c.canSend.freeText, isTrue);
      expect(c.canSend.until, DateTime.utc(2026, 12, 18, 20));
      expect(c.canSend.carries('image'), isTrue);
      expect(c.canSend.carries('voice'), isFalse);
      expect(c.canSend.reason, isNull);
      expect(c.lastMessage!.preview, 'salam');
      expect(c.unreadInbound, 2);
      expect(c.revision, 4);
      expect(c.orders['o1']!.total, 1500);
    });

    test(
      'a Telegram contact carries its username and may have no phone',
      () async {
        final r = _Recorder(
          (_) => {
            ..._thread,
            'contact_profile': {
              'name': null,
              'phone': null,
              'telegram_username': 'amine_dz',
            },
          },
        );
        final c = await r.messaging.conversations.get('s1', 'cvs_1');
        expect(c.telegramUsername, 'amine_dz');
        expect(c.contactPhone, isNull);
        expect(c.contactName, isNull);
      },
    );

    test('update sends only what is set; unassign sends null', () async {
      final r = _Recorder((_) => _thread);
      await r.messaging.conversations.update(
        's1',
        'cvs_1',
        assignee: 'user:7',
        labelsAdd: ['vip'],
        revision: 3,
      );
      await r.messaging.conversations.update('s1', 'cvs_1', unassign: true);
      await r.messaging.conversations.update(
        's1',
        'cvs_1',
        status: ConversationStatus.resolved,
      );
      expect(r.row(0), 'PATCH /stores/s1/messaging/conversations/cvs_1');
      expect(r.calls[0].data, {
        'assignee': 'user:7',
        'labels_add': ['vip'],
        'revision': 3,
      });
      expect(r.calls[1].data, {'assignee': null});
      expect(r.calls[2].data, {'status': 'resolved'});
    });

    test(
      'routes: counts, refs, messages, timeline, activity, read, typing, send',
      () async {
        final r = _Recorder(
          (o) => o.path.endsWith('/counts')
              ? {
                  'data': [
                    {'key': 'open', 'count': 3},
                    {'key': null, 'count': 1},
                  ],
                  'total': 5,
                }
              : {
                  'data': [],
                  'account': _thread['account'],
                  'id': 'mmsg_9',
                  'direction': 'outbound',
                  'status': 'queued',
                },
        );
        final counts = await r.messaging.conversations.counts(
          's1',
          'status',
          status: ['open'],
        );
        expect(counts, {'open': 3, null: 1});
        // The server's total survives (a thread with two labels counts once there).
        expect(counts.total, 5);
        await r.messaging.conversations.addRefs('s1', 'cvs_1', [
          'order:o1',
        ], idempotencyKey: 'key-12345678');
        await r.messaging.conversations.removeRef('s1', 'cvs_1', 'order:o1');
        await r.messaging.conversations.messages('s1', 'cvs_1', cursor: 'c');
        await r.messaging.conversations.timeline(
          's1',
          'cvs_1',
          include: ['messages', 'notes'],
        );
        await r.messaging.conversations.activity(
          's1',
          'cvs_1',
          kind: ['assigned'],
        );
        await r.messaging.conversations.markRead('s1', 'cvs_1', upTo: 'mmsg_5');
        await r.messaging.conversations.typing('s1', 'cvs_1');
        final sent = await r.messaging.conversations.send(
          's1',
          'cvs_1',
          content: {'type': 'text', 'body': 'hi'},
          refs: ['order:o1'],
          idempotencyKey: 'send-12345678',
        );
        expect(sent.single.id, 'mmsg_9');
        expect(
          [for (var i = 0; i < r.calls.length; i++) r.row(i)],
          [
            'GET /stores/s1/messaging/conversations/counts',
            'POST /stores/s1/messaging/conversations/cvs_1/refs',
            'DELETE /stores/s1/messaging/conversations/cvs_1/refs/order%3Ao1',
            'GET /stores/s1/messaging/conversations/cvs_1/messages',
            'GET /stores/s1/messaging/conversations/cvs_1/timeline',
            'GET /stores/s1/messaging/conversations/cvs_1/activity',
            'POST /stores/s1/messaging/conversations/cvs_1/read',
            'POST /stores/s1/messaging/conversations/cvs_1/typing',
            'POST /stores/s1/messaging/conversations/cvs_1/messages',
          ],
        );
        expect(r.calls[1].headers['Idempotency-Key'], 'key-12345678');
        expect(r.calls[4].queryParameters, {'include': 'messages,notes'});
        expect(r.calls[6].data, {'up_to': 'mmsg_5'});
        expect(r.calls[8].data, {
          'content': {'type': 'text', 'body': 'hi'},
          'refs': ['order:o1'],
        });
        expect((r.calls[8].data as Map).containsKey('actor'), isFalse);
      },
    );
  });

  group('notes, contacts, messages, batch', () {
    test('notes', () async {
      final r = _Recorder(
        (_) => {
          'id': 'mnote_1',
          'conversation': 'cvs_1',
          'author': 'user:7',
          'body': 'call back',
          'mentions': ['user:2'],
          'revision': 1,
        },
      );
      final note = await r.messaging.notes.create(
        's1',
        'cvs_1',
        body: 'call back',
        mentions: ['user:2'],
      );
      expect(note.author, 'user:7');
      await r.messaging.notes.update(
        's1',
        'cvs_1',
        'mnote_1',
        body: 'x',
        revision: 1,
      );
      await r.messaging.notes.delete('s1', 'cvs_1', 'mnote_1');
      expect(r.row(0), 'POST /stores/s1/messaging/conversations/cvs_1/notes');
      expect(r.calls[0].data, {
        'body': 'call back',
        'mentions': ['user:2'],
      });
      expect(
        r.row(1),
        'PATCH /stores/s1/messaging/conversations/cvs_1/notes/mnote_1',
      );
      expect(r.calls[1].data, {'body': 'x', 'revision': 1});
      expect(
        r.row(2),
        'DELETE /stores/s1/messaging/conversations/cvs_1/notes/mnote_1',
      );
    });

    test('a contact carries its Telegram username and country', () {
      final c = InboxContact.fromJson({
        'id': 'ctc_2',
        'phone': null,
        'country': 'DZ',
        'telegram': {'chat_id': '77', 'username': 'amine_dz'},
        'consent': {
          'marketing': {'whatsapp': 'opted_out'},
        },
      });
      expect(c.telegramUsername, 'amine_dz');
      expect(c.country, 'DZ');
      expect(c.phone, isNull);
      expect(InboxContact.fromJson({'id': 'x'}).telegramUsername, isNull);
    });

    test('can_send reasons name why the composer is limited', () {
      for (final reason in [
        CanSendReason.windowClosed,
        CanSendReason.customerFirst,
        CanSendReason.disconnected,
      ]) {
        final c = CanSend.fromJson({
          'free_text': false,
          'until': null,
          'content': [],
          'reason': reason,
        });
        expect(c.reason, reason);
        expect(c.windowClosed, reason == CanSendReason.windowClosed);
        expect(c.customerFirst, reason == CanSendReason.customerFirst);
        expect(c.disconnected, reason == CanSendReason.disconnected);
      }
    });

    test('merge posts the surviving contact; check sends nothing and reads reasons', () async {
      final r = _Recorder(
        (call) => call.path.endsWith('/merge')
            ? {'id': 'ctc_2', 'phone': '+213555123456'}
            : {
                'object': 'messaging.message_check',
                'ok': false,
                'results': [
                  {
                    'index': 0,
                    'ok': false,
                    'channel': 'telegram',
                    'account': 'snd_tg',
                    'reason': 'customer_first',
                    'reasons': [
                      {'channel': 'telegram', 'reason': 'customer_first'},
                    ],
                    'estimate': {'micros': '1000', 'currency': 'USD'},
                  },
                ],
              },
      );
      final kept = await r.messaging.contacts.merge(
        's1',
        'ctc_1',
        into: 'ctc_2',
        idempotencyKey: 'merge-12345678',
      );
      expect(kept.id, 'ctc_2');
      expect(r.row(0), 'POST /stores/s1/messaging/contacts/ctc_1/merge');
      expect(r.calls[0].data, {'into': 'ctc_2'});
      expect(r.calls[0].headers['Idempotency-Key'], 'merge-12345678');

      final check = await r.messaging.messages.check(
        's1',
        account: 'snd_tg',
        to: '0555123456',
        content: {'type': 'text', 'body': 'hi'},
      );
      expect(r.row(1), 'POST /stores/s1/messaging/messages/check');
      expect(r.calls[1].data, {
        'account': 'snd_tg',
        'to': '0555123456',
        'content': {'type': 'text', 'body': 'hi'},
      });
      expect(check.ok, isFalse);
      expect(check.first!.reason, 'customer_first');
      expect(check.first!.reasons, {'telegram': 'customer_first'});
      expect(check.first!.estimateMicros, '1000');
      expect(check.first!.account, 'snd_tg');
    });

    test('contacts, history by order and batch', () async {
      final r = _Recorder(
        (_) => {
          'id': 'ctc_1',
          'phone': '+213555123456',
          'results': [
            {'index': 0},
          ],
          'data': [],
        },
      );
      await r.messaging.contacts.list(
        's1',
        phone: '0555123456',
        ref: ['order:1', 'order:2'],
      );
      await r.messaging.contacts.get('s1', 'ctc_1');
      await r.messaging.contacts.update('s1', 'ctc_1', name: 'Karim');
      await r.messaging.contacts.setConsent(
        's1',
        'ctc_1',
        purpose: 'marketing',
        channel: 'sms',
        state: 'opted_in',
      );
      await r.messaging.contacts.addRefs('s1', 'ctc_1', ['order:1']);
      await r.messaging.contacts.removeRef('s1', 'ctc_1', 'order:1');
      await r.messaging.messages.list(
        's1',
        ref: ['order:9'],
        direction: 'outbound',
      );
      final results = await r.messaging.batch.send(
        's1',
        items: [
          {
            'to': '0555123456',
            'content': {'type': 'text', 'body': 'x'},
          },
        ],
      );
      expect(results.single['index'], 0);
      expect(
        [for (var i = 0; i < r.calls.length; i++) r.row(i)],
        [
          'GET /stores/s1/messaging/contacts',
          'GET /stores/s1/messaging/contacts/ctc_1',
          'PATCH /stores/s1/messaging/contacts/ctc_1',
          'POST /stores/s1/messaging/contacts/ctc_1/consent',
          'POST /stores/s1/messaging/contacts/ctc_1/refs',
          'DELETE /stores/s1/messaging/contacts/ctc_1/refs/order%3A1',
          'GET /stores/s1/messaging/messages',
          'POST /stores/s1/messaging/messages/batch',
        ],
      );
      expect(r.calls[0].queryParameters, {
        'phone': '0555123456',
        'ref': 'order:1,order:2',
      });
      expect(r.calls[3].data, {
        'purpose': 'marketing',
        'channel': 'sms',
        'state': 'opted_in',
      });
      expect(r.calls[6].queryParameters, {
        'ref': 'order:9',
        'direction': 'outbound',
      });
    });
  });

  group('spend', () {
    test('prices, spend and the cap; 402 codes are named', () async {
      final r = _Recorder((_) => {'data': [], 'cap': {}});
      await r.messaging.contacts.list('s1', q: '0555');
      await r.messaging.spend.prices('s1', country: 'DZ');
      await r.messaging.spend.get('s1', days: 7);
      await r.messaging.spend.setCap('s1', dailyCapMicros: '5000000');
      await r.messaging.spend.setCap('s1', dailyCapMicros: null);
      expect(
        [for (var i = 0; i < r.calls.length; i++) r.row(i)],
        [
          'GET /stores/s1/messaging/contacts',
          'GET /stores/s1/messaging/prices',
          'GET /stores/s1/messaging/spend',
          'PUT /stores/s1/messaging/spend/cap',
          'PUT /stores/s1/messaging/spend/cap',
        ],
      );
      expect(r.calls[0].queryParameters, {'q': '0555'});
      expect(r.calls[1].queryParameters, {'country': 'DZ'});
      expect(r.calls[2].queryParameters, {'days': 7});
      expect(r.calls[3].data, {
        'daily_cap_micros': '5000000',
        'verifications_bypass_cap': false,
      });
      expect(r.calls[4].data['daily_cap_micros'], isNull);

      DioException refusal(String code) => DioException(
        requestOptions: RequestOptions(path: '/x'),
        response: Response(
          requestOptions: RequestOptions(path: '/x'),
          statusCode: 402,
          data: {
            'code': code,
            'message': 'm',
            'details': {'day': '2026-12-15'},
          },
        ),
      );
      final capped = MessagingError.of(refusal('messaging_spend_cap_reached'));
      expect(capped.spendCapReached, isTrue);
      expect(capped.details['day'], '2026-12-15');
      expect(
        MessagingError.of(refusal('insufficient_balance')).insufficientBalance,
        isTrue,
      );
    });
  });

  group('live and rules', () {
    test('a live hint parses only when it names a thread', () {
      final ok = InboxLiveEvent.tryParse({
        'type': 'conversation.assigned',
        'id': 'cvs_1',
        'revision': 4,
        'updatedAt': '2026-12-15T08:00:00.000Z',
      });
      expect(ok!.type, 'conversation.assigned');
      expect(ok.revision, 4);
      expect(InboxLiveEvent.tryParse({'type': 7}), isNull);
      expect(InboxLiveEvent.tryParse(null), isNull);
      expect(inboxChannel('s1'), 'stores/s1/inbox');
    });

    test('rule actions, scopes and the confermer flag round-trip', () {
      final rule = MessagingRule.fromJson({
        'id': 'r1',
        'on': 'phase:ship',
        'template': 't',
        'locale': 'ar',
        'assignTo': 'user:7',
        'addLabels': ['shipped'],
      });
      expect(rule.assignTo, 'user:7');
      expect(rule.toJson()['addLabels'], ['shipped']);
      expect(
        MessagingRule.fromJson({
          'id': 'r',
          'on': 'paid',
          'template': 't',
          'locale': 'fr',
        }).addLabels,
        isEmpty,
      );
      expect(MemberScope.all, containsAll(['inbox', 'inbox.read']));
      expect(const ConfermerPermissions().canSeeAllThreads, isFalse);
      expect(
        ConfermerPermissions.fromJson({'canSeeAllThreads': true})
            .canSeeAllThreads,
        isTrue,
      );
    });
  });

  test('delete and presence: requests and answers', () async {
    final r = _Recorder(
      (o) => o.path.endsWith('/presence')
          ? {
              'object': 'messaging.presence',
              'state': 'typing',
              'last_seen_at': null,
            }
          : {
              'id': 'mmsg_1',
              'direction': 'outbound',
              'status': 'sent',
              'content': null,
              'deleted': {
                'for': 'everyone',
                'at': '2026-12-22T10:00:00Z',
                'by': 'user:7',
              },
            },
    );
    final gone = await r.messaging.conversations.deleteMessage(
      's1',
      'cvs_1',
      'mmsg_1',
      everyone: true,
    );
    await r.messaging.conversations.deleteMessage('s1', 'cvs_1', 'mmsg_1');
    final presence = await r.messaging.conversations.presence('s1', 'cvs_1');

    expect(
      r.row(0),
      'DELETE /stores/s1/messaging/conversations/cvs_1/messages/mmsg_1',
    );
    expect(r.calls[0].queryParameters, {'for': 'everyone'});
    expect(r.calls[1].queryParameters, {'for': 'me'});
    expect(r.row(2), 'GET /stores/s1/messaging/conversations/cvs_1/presence');
    expect(gone.content, isNull);
    expect(gone.deleted!.everyone, isTrue);
    expect(gone.deleted!.by, 'user:7');
    expect(presence.online, isTrue);
    expect(presence.typing, isTrue);
    expect(presence.lastSeenAt, isNull);

    final caps = MessagingCapabilities.fromJson({
      'presence': true,
      'delete': {'everyone': true, 'hours': 48, 'inbound': false},
    });
    expect(caps.presence, isTrue);
    expect(caps.delete!.hours, 48);
    expect(MessagingCapabilities.fromJson({'delete': null}).delete, isNull);
    expect(MessagingCapabilities.fromJson({}).presence, isFalse);
  });
}
