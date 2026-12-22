// WhatsApp & SMS order messages: settings JSON (store.integrations.messaging) and the requests
// `MessagingRepository` sends (no network). Contract: backend messaging_rules.ts,
// MessagingStoreIntegrationSchema and messaging_controller.ts.
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:feeef/feeef.dart';
import 'package:feeef/interfaces/embadded/store_integrations.dart';
import 'package:test/test.dart';

class _Recorder {
  _Recorder(this.respond) {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          calls.add(options);
          final (status, data) = respond(options);
          if (status >= 400) {
            handler.reject(
              DioException(
                requestOptions: options,
                type: DioExceptionType.badResponse,
                response: Response(
                  requestOptions: options,
                  statusCode: status,
                  data: data,
                ),
              ),
            );
            return;
          }
          handler.resolve(
            Response(requestOptions: options, data: data, statusCode: status),
          );
        },
      ),
    );
  }

  final (int, dynamic) Function(RequestOptions) respond;
  final calls = <RequestOptions>[];
  final dio = Dio(BaseOptions(baseUrl: 'https://feeef.test/v1'));
  late final messaging = MessagingRepository(client: dio);
}

const _settings = {
  'active': true,
  'confirmation': {
    'enabled': true,
    'accounts': ['snd_abc123', 'acc_sms1'],
    'on': 'phase:open',
    'template': 'mtp_confirm',
    'confirmButton': 'q0',
    'cancelButton': 'q1',
    'confirmStatusId': null,
    'cancelStatusId': 'st_cancel',
    'waitHours': 24,
  },
  'updates': {
    'accounts': ['snd_abc123'],
    'rules': [
      {'id': 'shipped', 'on': 'phase:ship', 'template': 'mtp_shipped'},
      {'id': 'conf', 'on': 'status:st_conf', 'template': 'mtp_confirmed'},
    ],
  },
};

void main() {
  group('settings JSON', () {
    test('round-trips the backend shape, nulls kept', () {
      final m = MessagingIntegration.fromJson(_settings);
      expect(m.active, isTrue);
      expect(m.updates.accounts, ['snd_abc123']);
      expect(m.confirmation!.accounts, ['snd_abc123', 'acc_sms1']);
      expect(m.updates.rules.first.trigger, isA<PixelPhaseTrigger>());
      expect(m.updates.rules[1].trigger, isA<PixelStatusTrigger>());
      expect(m.confirmation!.waitHours, 24.0);
      expect(m.confirmation!.confirmStatusId, isNull);

      final json = jsonDecode(jsonEncode(m.toJson())) as Map<String, dynamic>;
      final updates = json['updates'] as Map<String, dynamic>;
      expect(updates['accounts'], ['snd_abc123']);
      // Rule actions are optional in the validator; the model writes them as empty.
      expect(updates['rules'], [
        for (final rule in (_settings['updates'] as Map)['rules'] as List)
          {
            ...(rule as Map<String, dynamic>),
            'assignTo': null,
            'addLabels': <String>[],
          },
      ]);
      expect(json.containsKey('senderId'), isFalse);
      final confirmation = json['confirmation'] as Map<String, dynamic>;
      expect(confirmation['accounts'], ['snd_abc123', 'acc_sms1']);
      // The validator requires these keys (nullable, not optional).
      expect(confirmation.containsKey('cancelButton'), isTrue);
      expect(confirmation.containsKey('confirmStatusId'), isTrue);
      expect(confirmation['confirmStatusId'], isNull);
      expect(confirmation['waitHours'], 24);
      expect(MessagingIntegration.fromJson(json), m);
    });

    test('defaults for an empty object; no confirmation is sent as null', () {
      final m = MessagingIntegration.fromJson(const {});
      expect(m.active, isFalse);
      expect(m.updates.rules, isEmpty);
      expect(m.updates.accounts, isEmpty);
      expect(m.confirmation, isNull);
      final json = m.toJson();
      expect(json['confirmation'], isNull);
      expect(json['updates'], {'accounts': <String>[], 'rules': <Object>[]});
    });

    test('a rule has no channels', () {
      final rule = MessagingRule.fromJson(const {
        'id': 'r',
        'on': 'paid',
        'template': 'mtp_t',
      });
      expect(rule.template, 'mtp_t');
      expect(rule.toJson().containsKey('locale'), isFalse);
      expect(rule.toJson().containsKey('channels'), isFalse);
      expect(rule.trigger, isA<PixelPaidTrigger>());
    });

    test('StoreIntegrations carries messaging', () {
      final store = StoreIntegrations.fromJson({'messaging': _settings});
      expect(store.messaging!.updates.rules.length, 2);
      final messaging = store.toJson()['messaging'] as Map;
      expect((messaging['updates'] as Map)['accounts'], ['snd_abc123']);
      expect(messaging.containsKey('senderId'), isFalse);
    });
  });

  group('order ledger', () {
    test('reads claims.messageSends oldest first', () {
      final sends = OrderMessageSend.fromClaims({
        'messageSends': {
          'rule:shipped': {
            'at': '2026-10-31T10:00:00.000Z',
            'status': 'failed',
            'message': 'msg_2',
            'error': 'no_whatsapp',
          },
          'confirmation': {
            'at': '2026-10-30T10:00:00.000Z',
            'status': 'read',
            'message': 'msg_1',
          },
        },
      });
      expect(sends.map((s) => s.key), ['confirmation', 'rule:shipped']);
      expect(sends.last.error, 'no_whatsapp');
      expect(OrderMessageSend.fromClaims(null), isEmpty);
    });
  });

  group('repository', () {
    test(
      'accounts parses rows (camelCase), capabilities and connect options',
      () async {
        final r = _Recorder(
          (_) => (
            200,
            {
              'data': [
                {
                  'id': 'snd_abc123',
                  'kind': 'whatsapp_business',
                  'channel': 'whatsapp',
                  'owner': 'project',
                  'name': 'Demo Shop',
                  'address': '+213555000111',
                  'status': 'restricted',
                  'fix': 'reconnect',
                  'capabilities': {
                    'start': 'template',
                    'window_hours': 24,
                    'content': ['text', 'template', 'image'],
                    'voice': true,
                    'interactive': true,
                    'media': {'image': {'max_bytes': 5242880, 'types': ['image/jpeg']}},
                    'pacing': false,
                    'templates': 'required_outside_window',
                  },
                  'connection': {
                    'via': 'token',
                    'phone_number_id': '1',
                    'quality': 'green',
                    'templates_synced_at': '2026-10-31T09:00:00.000Z',
                  },
                  'created_at': '2026-12-18T10:00:00Z',
                  'updated_at': '2026-12-18T11:00:00Z',
                },
                {
                  'id': 'acc_p',
                  'kind': 'whatsapp_business',
                  'owner': 'platform',
                  'name': 'Feeef',
                  'status': 'connected',
                },
                {
                  'id': 'acc_future',
                  'kind': 'carrier_pigeon',
                  'owner': 'project',
                },
              ],
              'connect': [
                {
                  'kind': 'whatsapp_business',
                  'via': ['facebook', 'token'],
                },
                {'kind': 'telegram_bot'},
                {'kind': 'carrier_pigeon'},
              ],
            },
          ),
        );
        final page = await r.messaging.accounts('st 1');
        expect(r.calls.single.path, '/stores/st%201/messaging/accounts');
        // A kind this client doesn't know is skipped, not a crash.
        expect(page.data.map((a) => a.id), ['snd_abc123', 'acc_p']);
        final own = page.data.first;
        expect(own.kind, AccountKind.whatsappBusiness);
        expect(own.channel, 'whatsapp');
        expect(own.owner, AccountOwner.project);
        expect(own.name, 'Demo Shop');
        expect(own.status, AccountStatus.restricted);
        expect(own.fix, AccountFix.reconnect);
        expect(own.connection['phone_number_id'], '1');
        expect(own.createdAt, isNotNull);
        expect(own.ref.address, '+213555000111');
        expect(page.data[1].owner, AccountOwner.platform);
        expect(page.data[1].fix, isNull);
        final caps = own.capabilities!;
        expect(caps.templateFirst, isTrue);
        expect(caps.customerFirst, isFalse);
        expect(caps.windowHours, 24);
        expect(caps.content, contains('image'));
        expect(caps.media['image']!.takes('image/jpeg', 5242880), isTrue);
        expect(caps.media['image']!.takes('image/webp', 10), isFalse);
        expect(caps.templates, 'required_outside_window');
        expect(page.connect.map((c) => c.kind), [
          AccountKind.whatsappBusiness,
          AccountKind.telegramBot,
        ]);
        expect(
          page.canConnect(
            AccountKind.whatsappBusiness,
            via: ConnectVia.facebook,
          ),
          isTrue,
        );
        expect(
          page.canConnect(AccountKind.telegramBot, via: ConnectVia.facebook),
          isFalse,
        );
        expect(page.canConnect(AccountKind.whatsappQr), isFalse);
      },
    );

    test('connect sends each kind as a trimmed, tagged body', () async {
      final r = _Recorder(
        (_) => (
          201,
          {
            'data': {
              'id': 'acc_new',
              'kind': 'whatsapp_business',
              'owner': 'project',
              'name': 'Shop',
              'status': 'connected',
            },
          },
        ),
      );
      final out = await r.messaging.connect(
        's1',
        const CreateAccount.whatsappBusinessToken(
          phoneNumberId: ' 1234 ',
          wabaId: '5678',
          accessToken: 'EAAB',
          appSecret: 'sec',
          name: '  ',
        ),
      );
      final call = r.calls.single;
      expect(call.method, 'POST');
      expect(call.path, '/stores/s1/messaging/accounts');
      expect(call.data, {
        'kind': 'whatsapp_business',
        'via': 'token',
        'phone_number_id': '1234',
        'waba_id': '5678',
        'access_token': 'EAAB',
        'app_secret': 'sec',
      });
      expect(out.account.id, 'acc_new');
      expect(out.pairing, isNull);

      await r.messaging.connect(
        's1',
        const CreateAccount.whatsappBusinessFacebook(code: ' code '),
      );
      expect(r.calls.last.data, {
        'kind': 'whatsapp_business',
        'via': 'facebook',
        'code': 'code',
      });
      await r.messaging.connect(
        's1',
        const CreateAccount.sms(
          accountSid: ' AC1 ',
          authToken: 'tok',
          from: 'SHOP',
          name: 'SMS',
        ),
      );
      expect(r.calls.last.data, {
        'kind': 'sms',
        'account_sid': 'AC1',
        'auth_token': 'tok',
        'from': 'SHOP',
        'name': 'SMS',
      });
      expect(
        const CreateAccount.telegramBot(botToken: 't').kind.channel,
        'telegram',
      );
    });

    test('whatsappSignup returns the page URL', () async {
      final r = _Recorder(
        (_) => (
          200,
          {
            'data': {
              'url':
                  'https://api.test/v1/integrations/whatsapp/signup?state=abc',
              'expiresAt': '2026-12-17T10:20:00.000Z',
            },
          },
        ),
      );
      final url = await r.messaging.whatsappSignup('s1');
      expect(url.queryParameters['state'], 'abc');
      expect(r.calls.single.method, 'POST');
      expect(
        r.calls.single.path,
        '/stores/s1/messaging/accounts/whatsapp-signup',
      );
    });

    test('connect a QR number reads the first pairing', () async {
      final r = _Recorder(
        (_) => (
          201,
          {
            'data': {
              'id': 'acc_qr',
              'kind': 'whatsapp_qr',
              'owner': 'project',
              'name': 'Shop',
              'status': 'connecting',
            },
            'pairing': {
              'state': 'pairing',
              'qr': '2@qr',
              'qr_expires_at': '2026-12-17T10:00:20Z',
            },
          },
        ),
      );
      final out = await r.messaging.connect(
        's1',
        const CreateAccount.whatsappQr(name: ' Shop '),
      );
      expect(r.calls.single.path, '/stores/s1/messaging/accounts');
      expect(r.calls.single.data, {'kind': 'whatsapp_qr', 'name': 'Shop'});
      expect(out.account.kind, AccountKind.whatsappQr);
      expect(out.account.status, AccountStatus.connecting);
      expect(out.pairing!.qr, '2@qr');
      expect(out.pairing!.qrExpiresAt, isNotNull);
      expect(out.pairing!.isConnected, isFalse);
    });

    test('pairing sends digits only and reads code and connected', () async {
      final r = _Recorder((o) {
        final withPhone = o.queryParameters.containsKey('phone');
        return (
          200,
          {
            'data': withPhone
                ? {'state': 'pairing', 'code': 'ABCD1234'}
                : {
                    'state': 'connected',
                    'status': 'connected',
                    'phone': '213555123456',
                    'name': 'Shop',
                  },
          },
        );
      });
      final code = await r.messaging.pairing(
        's1',
        'acc_qr',
        phone: '+213 555 12 34 56',
      );
      expect(r.calls.last.path, '/stores/s1/messaging/accounts/acc_qr/pairing');
      expect(r.calls.last.queryParameters, {'phone': '213555123456'});
      expect(code.code, 'ABCD1234');
      final done = await r.messaging.pairing('s1', 'acc_qr');
      expect(r.calls.last.queryParameters, isEmpty);
      expect(done.isConnected, isTrue);
      expect(done.phone, '213555123456');
    });

    test('connect a Telegram user, read capacity, send the password', () async {
      final r = _Recorder((o) {
        if (o.path.endsWith('/password')) {
          return (
            200,
            {
              'data': {'state': 'connected', 'phone': '@shop'},
            },
          );
        }
        return (
          201,
          {
            'data': {
              'id': 'acc_tu',
              'kind': 'telegram_user',
              'owner': 'project',
              'name': 'Me',
              'status': 'connected',
              'capacity': {
                'level': 'low',
                'new_chats_left': 4,
                'resets_at': '2026-12-20T10:00:00Z',
                'wait_until': null,
              },
            },
            'pairing': {
              'state': 'password_needed',
              'qr': null,
              'password_hint': 'my dog',
            },
          },
        );
      });
      final out = await r.messaging.connect(
        's1',
        const CreateAccount.telegramUser(name: ' Me '),
      );
      expect(r.calls.single.data, {'kind': 'telegram_user', 'name': 'Me'});
      expect(out.account.kind, AccountKind.telegramUser);
      expect(out.account.channel, 'telegram');
      expect(out.account.capacity!.isLow, isTrue);
      expect(out.account.capacity!.newChatsLeft, 4);
      expect(out.account.capacity!.resetsAt, isNotNull);
      expect(out.account.capacity!.waitUntil, isNull);
      expect(out.pairing!.needsPassword, isTrue);
      expect(out.pairing!.passwordHint, 'my dog');
      final done = await r.messaging.submitPassword('s1', 'acc_tu', 'secret');
      expect(
        r.calls.last.path,
        '/stores/s1/messaging/accounts/acc_tu/password',
      );
      expect(r.calls.last.data, {'password': 'secret'});
      expect(done.isConnected, isTrue);
    });

    test('a Telegram account links by phone number and login code', () async {
      final r = _Recorder(
        (c) => (
          200,
          {
            'data': c.path.endsWith('/code')
                ? {'state': 'password_needed', 'password_hint': 'pet'}
                : {
                    'state': 'code_needed',
                    'status': 'connecting',
                    'code_via': 'sms',
                  },
          },
        ),
      );
      final asked = await r.messaging.pairing(
        's1',
        'acc_tu',
        phone: '213770000001',
      );
      expect(r.calls.single.queryParameters, {'phone': '213770000001'});
      expect(asked.needsCode, isTrue);
      expect(asked.codeVia, 'sms');
      final next = await r.messaging.submitCode('s1', 'acc_tu', '12345');
      expect(r.calls.last.path, '/stores/s1/messaging/accounts/acc_tu/code');
      expect(r.calls.last.data, {'code': '12345'});
      expect(next.needsPassword, isTrue);
    });

    test('a logged-out QR account says what to do: rescan', () async {
      final r = _Recorder(
        (_) => (
          200,
          {
            'data': [
              {
                'id': 'acc_qr',
                'kind': 'whatsapp_qr',
                'owner': 'project',
                'name': 'Shop',
                'status': 'disconnected',
                'fix': 'rescan',
              },
            ],
            'connect': [
              {'kind': 'whatsapp_qr'},
            ],
          },
        ),
      );
      final accounts = await r.messaging.accounts('s1');
      final qr = accounts.data.single;
      expect(qr.kind, AccountKind.whatsappQr);
      expect(qr.status, AccountStatus.disconnected);
      expect(qr.fix, AccountFix.rescan);
      expect(accounts.canConnect(AccountKind.whatsappQr), isTrue);
    });

    test('connect a Telegram bot sends the bot token trimmed', () async {
      final r = _Recorder(
        (_) => (
          201,
          {
            'data': {
              'id': 'acc_tg',
              'kind': 'telegram_bot',
              'owner': 'project',
              'name': 'Shop bot',
              'address': '@shop_bot',
              'status': 'connected',
              'connection': {
                'username': 'shop_bot',
                'link': 'https://t.me/shop_bot',
              },
            },
          },
        ),
      );
      final out = await r.messaging.connect(
        's1',
        const CreateAccount.telegramBot(
          botToken: ' 123:abc ',
          name: 'Shop bot',
        ),
      );
      final call = r.calls.single;
      expect(call.method, 'POST');
      expect(call.path, '/stores/s1/messaging/accounts');
      expect(call.data, {
        'kind': 'telegram_bot',
        'bot_token': '123:abc',
        'name': 'Shop bot',
      });
      expect(out.account.channel, 'telegram');
      expect(out.account.address, '@shop_bot');
      expect(out.account.connection['link'], 'https://t.me/shop_bot');
    });

    test(
      'templates, variables, sync, delete and test hit their routes',
      () async {
        final r = _Recorder((o) {
          if (o.path.endsWith('/variables')) {
            return (
              200,
              {
                'object': 'list',
                'data': [
                  {
                    'key': 'customer_name',
                    'label': 'Customer name',
                    'example': 'Amine',
                  },
                  {'key': 'tracking', 'label': 'Tracking', 'example': 'ECO1'},
                ],
                if (o.queryParameters['order'] != null)
                  'values': {'customer_name': 'Amina', 'tracking': ''},
              },
            );
          }
          if (o.path.endsWith('/templates')) {
            return (
              200,
              {
                'object': 'list',
                'data': [
                  {
                    'id': 'mtp_1',
                    'object': 'messaging.template',
                    'kind': 'whatsapp',
                    'scope': 'project',
                    'account_id': 'acc_abc123',
                    'name': 'confirm_order',
                    'locale': 'ar',
                    'category': 'utility',
                    'status': 'in_review',
                    'parts': [
                      {'type': 'text', 'text': 'Hello {{customer_name}}'},
                    ],
                    'variables': [
                      {'key': 'customer_name', 'slot': '1', 'example': 'Amine'},
                    ],
                    'provider_components': [
                      {
                        'type': 'BUTTONS',
                        'buttons': [
                          {'type': 'URL', 'text': 'Track'},
                          {'type': 'QUICK_REPLY', 'text': 'Confirm'},
                          {'type': 'QUICK_REPLY', 'text': 'Cancel'},
                        ],
                      },
                    ],
                    'usable': false,
                    'reason': 'window_closed',
                    'updated_at': '2026-12-19T10:00:00Z',
                  },
                  {
                    'id': 'mtp_2',
                    'kind': 'sequence',
                    'name': 'welcome',
                    'parts': [
                      {'type': 'text', 'text': 'Salam'},
                      {'type': 'text', 'text': 'Welcome'},
                    ],
                    'variables': <Object>[],
                    'usable': true,
                  },
                ],
                'next_cursor': 'c2',
              },
            );
          }
          if (o.path.endsWith('/test')) {
            return (
              200,
              {
                'data': {'id': 'msg_1', 'status': 'queued'},
              },
            );
          }
          if (o.method == 'DELETE') return (204, null);
          return (
            200,
            {
              'data': {'synced': 3},
            },
          );
        });
        final page = await r.messaging.templates(
          's1',
          kind: TemplateKind.whatsapp,
          account: 'acc_x',
          conversation: 'cvs_1',
        );
        expect(r.calls.last.queryParameters, {
          'kind': 'whatsapp',
          'account': 'acc_x',
          'conversation': 'cvs_1',
        });
        expect(page.nextCursor, 'c2');
        final tpl = page.data.first;
        expect(tpl.kind, TemplateKind.whatsapp);
        expect(tpl.status, TemplateStatus.inReview);
        expect(tpl.accountId, 'acc_abc123');
        expect(tpl.body, 'Hello {{customer_name}}');
        expect(tpl.variables.single.slot, '1');
        // `q` + position among ALL the buttons.
        expect(tpl.quickReplies.map((b) => (b.id, b.title)), [
          ('q1', 'Confirm'),
          ('q2', 'Cancel'),
        ]);
        expect(tpl.usable, isFalse);
        expect(tpl.reason, TemplateReason.windowClosed);
        final seq = page.data.last;
        expect(seq.kind, TemplateKind.sequence);
        expect(seq.parts.map((p) => p.text), ['Salam', 'Welcome']);
        expect(seq.status, isNull);

        await r.messaging.templates('s1');
        expect(r.calls.last.queryParameters, isEmpty);

        final catalog = await r.messaging.variables('s1');
        expect(catalog.data.map((v) => v.key), ['customer_name', 'tracking']);
        expect(catalog.values, isNull);
        final filled = await r.messaging.variables('s1', order: 'o1');
        expect(r.calls.last.queryParameters, {'order': 'o1'});
        expect(filled.values, {'customer_name': 'Amina', 'tracking': ''});
        await r.messaging.variables('s1', locale: 'ar');
        expect(r.calls.last.queryParameters, {'locale': 'ar'});

        expect(await r.messaging.syncTemplates('s1', 'acc_x'), {'synced': 3});
        expect(
          r.calls.last.path,
          '/stores/s1/messaging/accounts/acc_x/sync-templates',
        );

        await r.messaging.deleteAccount('s1', 'acc_x');
        expect(r.calls.last.method, 'DELETE');
        expect(r.calls.last.path, '/stores/s1/messaging/accounts/acc_x');

        final sent = await r.messaging.sendTest(
          's1',
          to: ' 0555 ',
          template: 'mtp_1',
          order: 'o1',
        );
        expect(r.calls.last.data, {
          'to': '0555',
          'template': 'mtp_1',
          'order': 'o1',
        });
        expect(sent.status, 'queued');
      },
    );

    test('a template send names an order or gives values', () {
      expect(
        const TemplateContent(
          template: 'mtp_1',
          order: 'o1',
          variables: {'tracking': 'T1'},
        ).toJson(),
        {
          'type': 'template',
          'template': 'mtp_1',
          'variables': {'tracking': 'T1'},
          'order': 'o1',
        },
      );
      expect(const TemplateContent(template: 'mtp_1').toJson(), {
        'type': 'template',
        'template': 'mtp_1',
      });
    });

    test(
      'MessagingError reads disabled, Cloud failures and field errors',
      () async {
        final r = _Recorder((o) {
          if (o.path.endsWith('/accounts') && o.method == 'GET') {
            return (503, {'code': 'messaging_disabled', 'message': 'not yet'});
          }
          if (o.path.endsWith('/test')) {
            return (
              422,
              {'message': 'Enter a valid phone number', 'field': 'to'},
            );
          }
          return (502, {'code': 'messaging_unavailable', 'message': 'down'});
        });
        Future<MessagingError> failure(Future<void> Function() call) async {
          try {
            await call();
          } catch (e) {
            return MessagingError.of(e);
          }
          fail('expected an error');
        }

        expect(
          (await failure(() => r.messaging.accounts('s1'))).disabled,
          isTrue,
        );
        final cloud = await failure(() => r.messaging.templates('s1'));
        expect(cloud.cloudFailed, isTrue);
        expect(cloud.code, 'messaging_unavailable');
        final field = await failure(
          () => r.messaging.sendTest('s1', to: 'x', template: 'mtp_t'),
        );
        expect(field.status, 422);
        expect(field.field, 'to');
      },
    );
  });

  group('templates you create', () {
    final presetJson = {
      'key': 'order_confirmation',
      'title': 'Order confirmation',
      'description': 'Asks the customer to confirm.',
      'category': 'utility',
      'use': 'confirmation',
      'on': 'phase:open',
      'template': {
        'kind': 'whatsapp',
        'name': 'order_confirmation',
        'locale': 'en',
        'category': 'utility',
        'header': {'text': 'Confirm your order'},
        'body': 'Hello {{customer_name}}, order {{order_number}}.',
        'buttons': [
          {'type': 'quick_reply', 'text': 'Confirm order'},
          {'type': 'quick_reply', 'text': 'Cancel order'},
        ],
      },
    };
    final row = {
      'id': 'mtp_1',
      'kind': 'whatsapp',
      'account_id': 'acc_own',
      'name': 'order_confirmation',
      'locale': 'en',
      'category': 'utility',
      'status': 'rejected',
      'rejection_reason': 'INVALID_FORMAT',
      'updated_at': '2026-12-19T10:00:00Z',
      'parts': [
        {
          'type': 'text',
          'text': 'Hello {{customer_name}}, order {{order_number}}.',
        },
      ],
      'variables': [
        {'key': 'customer_name', 'slot': '1', 'example': 'Amine'},
        {'key': 'order_number', 'slot': '2', 'example': 'A-1'},
        {'key': 'tracking', 'slot': 'header_1', 'example': 'ECO1'},
      ],
      'provider_components': [
        {'type': 'HEADER', 'format': 'TEXT', 'text': 'Confirm {{1}}'},
        {'type': 'BODY', 'text': 'Hello {{1}}, order {{2}}.'},
        {'type': 'FOOTER', 'text': 'Thanks'},
        {
          'type': 'BUTTONS',
          'buttons': [
            {'type': 'QUICK_REPLY', 'text': 'Confirm order'},
            {
              'type': 'URL',
              'text': 'Track',
              'url': 'https://x.test/t/{{1}}',
              'example': ['https://x.test/t/abc'],
            },
          ],
        },
      ],
    };

    test('presets, create, submit, edit and delete hit their routes', () async {
      final r = _Recorder((o) {
        if (o.path.endsWith('/template-presets')) {
          return (
            200,
            {
              'data': [presetJson],
              'locale': 'en',
            },
          );
        }
        if (o.method == 'DELETE') return (204, null);
        return (
          o.method == 'POST' && !o.path.endsWith('/submit') ? 201 : 200,
          {...row, 'status': 'in_review'},
        );
      });
      final presets = await r.messaging.templatePresets('s1', locale: 'en');
      expect(presets.single.key, 'order_confirmation');
      expect(presets.single.on, 'phase:open');
      expect(presets.single.template.buttons.map((b) => b.text), [
        'Confirm order',
        'Cancel order',
      ]);
      expect(r.calls.last.queryParameters, {'locale': 'en'});

      final created = await r.messaging.createTemplate(
        's1',
        CreateTemplate.whatsapp(
          account: 'acc_own',
          draft: presets.single.template,
        ),
        idempotencyKey: 'k-1',
      );
      expect(created.status, TemplateStatus.inReview);
      final post = r.calls.last;
      expect(post.method, 'POST');
      expect(post.path, '/stores/s1/messaging/templates');
      expect(post.headers['Idempotency-Key'], 'k-1');
      expect(jsonDecode(jsonEncode(post.data)), {
        ...(presetJson['template'] as Map),
        'account': 'acc_own',
      });

      await r.messaging.createTemplate(
        's1',
        CreateTemplate.sequence(name: 'welcome', texts: ['Salam', 'Hi']),
      );
      expect(r.calls.last.data, {
        'kind': 'sequence',
        'name': 'welcome',
        'parts': [
          {'type': 'text', 'text': 'Salam'},
          {'type': 'text', 'text': 'Hi'},
        ],
      });
      await r.messaging.createTemplate(
        's1',
        CreateTemplate.message(name: 'one', text: 'Salam'),
      );
      expect((r.calls.last.data as Map)['kind'], 'message');

      await r.messaging.submitTemplate('s1', 'mtp_1');
      expect(r.calls.last.method, 'POST');
      expect(r.calls.last.path, '/stores/s1/messaging/templates/mtp_1/submit');

      final draft = MessagingTemplateDraft.fromTemplate(
        MessagingTemplate.fromJson(row),
      );
      await r.messaging.updateTemplate(
        's1',
        'mtp_1',
        content: draft.copyWith(body: 'Hi {{customer_name}}.'),
      );
      final patch = r.calls.last;
      expect(patch.method, 'PATCH');
      expect(patch.path, '/stores/s1/messaging/templates/mtp_1');
      expect((patch.data as Map).containsKey('name'), isFalse);
      expect((patch.data as Map).containsKey('locale'), isFalse);
      expect((patch.data as Map)['body'], 'Hi {{customer_name}}.');
      expect(patch.headers['Idempotency-Key'], startsWith('ff-tpl-'));

      await r.messaging.updateTemplate('s1', 'mtp_2', texts: ['Hello']);
      expect(r.calls.last.data, {
        'parts': [
          {'type': 'text', 'text': 'Hello'},
        ],
      });

      await r.messaging.deleteTemplate('s1', 'mtp_1');
      expect(r.calls.last.method, 'DELETE');
      expect(r.calls.last.path, '/stores/s1/messaging/templates/mtp_1');
    });

    test('a stored template reads back as the draft it was made from', () {
      final draft = MessagingTemplateDraft.fromTemplate(
        MessagingTemplate.fromJson(row),
      );
      expect(draft.name, 'order_confirmation');
      expect(draft.locale, 'en');
      // Meta holds the title variable numbered; the draft writes its name.
      expect(draft.header, 'Confirm {{tracking}}');
      expect(draft.body, 'Hello {{customer_name}}, order {{order_number}}.');
      expect(draft.footer, 'Thanks');
      expect(draft.buttons.map((b) => b.type), ['quick_reply', 'url']);
      // Only what replaces {{1}} is kept of a link's example.
      expect(draft.buttons.last.example, 'abc');
      expect(draft.examples['customer_name'], 'Amine');
    });

    test('verification drafts send only their code options', () {
      const draft = MessagingTemplateDraft(
        name: 'verification_code',
        locale: 'ar',
        category: MessagingTemplateCategory.authentication,
        body: 'ignored',
        authentication: MessagingTemplateAuthentication(
          codeExpirationMinutes: 10,
          button: MessagingOtpButton(text: 'نسخ الرمز'),
        ),
      );
      expect(draft.toJson(), {
        'name': 'verification_code',
        'locale': 'ar',
        'category': 'authentication',
        'authentication': {
          'security_recommendation': true,
          'code_expiration_minutes': 10,
          'button': {'type': 'copy_code', 'text': 'نسخ الرمز'},
        },
      });
    });

    test('errors keep Meta’s words and field paths', () async {
      var n = 0;
      final r = _Recorder((o) {
        n++;
        if (n == 1) {
          return (
            400,
            {
              'code': 'validation_failed',
              'message': 'body: …',
              'details': {
                'fields': [
                  {'path': 'body', 'message': 'Write the message.'},
                  {'path': 'buttons.1.text', 'message': 'Too long.'},
                ],
              },
            },
          );
        }
        if (n == 2) {
          return (
            422,
            {
              'code': 'messaging_template_rejected',
              'message': 'WhatsApp refused this template.',
              'details': {'provider_message': 'Looks like marketing.'},
            },
          );
        }
        return (409, {'code': 'messaging_template_exists', 'message': 'Taken'});
      });
      const draft = MessagingTemplateDraft(
        name: 'x',
        locale: 'en',
        category: 'utility',
      );
      Future<MessagingError> failure() async {
        try {
          await r.messaging.createTemplate(
            's1',
            const CreateTemplate.whatsapp(account: 'acc_own', draft: draft),
          );
        } catch (e) {
          return MessagingError.of(e);
        }
        fail('expected an error');
      }

      final invalid = await failure();
      expect(invalid.fieldErrors, {
        'body': 'Write the message.',
        'buttons.1.text': 'Too long.',
      });
      final rejected = await failure();
      expect(rejected.templateRejected, isTrue);
      expect(rejected.providerMessage, 'Looks like marketing.');
      expect((await failure()).templateExists, isTrue);
    });
  });
}
