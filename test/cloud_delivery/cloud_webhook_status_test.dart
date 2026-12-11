import 'package:feeef/cloud_delivery/cloud_delivery_api.dart';
import 'package:test/test.dart';

void main() {
  Map<String, dynamic> account(Map<String, dynamic> extra) => {
    'id': 'ca_1',
    'courierId': 'zrexpress',
    'provider': 'zrexpress',
    'name': 'ZR',
    ...extra,
  };

  test('reads the webhook status Cloud reports', () {
    final a = CloudCarrierAccount.fromJson(
      account({
        'webhookUrl': 'https://x.test/hook',
        'webhook': {
          'mode': 'auto',
          'state': 'error',
          'url': 'https://x.test/hook',
          'polling': false,
          'canRefresh': true,
          'lastEventAt': '2026-12-11T06:00:00.000Z',
          'error': 'limit of 3',
        },
      }),
    );
    expect(a.webhook.isAuto, isTrue);
    expect(a.webhook.state, CloudWebhookState.error);
    expect(a.webhook.error, 'limit of 3');
    expect(a.webhook.canRefresh, isTrue);
    expect(CloudCarrierAccount.fromJson(a.toJson()).webhook.state, CloudWebhookState.error);
  });

  test('an older Cloud without the field falls back on the link', () {
    final manual = CloudCarrierAccount.fromJson(
      account({'webhookUrl': 'https://x.test/hook'}),
    );
    expect(manual.webhook.mode, CloudWebhookMode.manual);
    expect(manual.webhook.state, CloudWebhookState.waiting);
    final none = CloudCarrierAccount.fromJson(account({}));
    expect(none.webhook.hasWebhook, isFalse);
  });

  test('a webhook event keeps the carrier status and what Cloud did', () {
    final e = CloudWebhookEvent.fromJson({
      'id': 7,
      'rawStatus': 'sortie_en_livraison',
      'trackingId': 'ZR-1',
      'outcome': 'ignored',
      'reason': 'older',
      'createdAt': '2026-12-11T06:00:00.000Z',
    });
    expect(e.type, 'sortie_en_livraison');
    expect(e.tracking, 'ZR-1');
    expect(e.outcome, 'ignored');
    expect(e.reason, 'older');
  });
}
