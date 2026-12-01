import 'package:dio/dio.dart';
import 'package:feeef/finance/recurring.dart';
import 'package:feeef/team/team_repository.dart';
import 'package:test/test.dart';

/// `ff.team` (feeef.all docs/team-pay/PLAN.md): wire shapes in and out.
void main() {
  test(
    'rules go out with the API trigger names, negative only for returns',
    () {
      expect(
        const TeamRuleInput.fixed(TeamTrigger.orderConfirmed, 50).toJson(),
        {'trigger': 'order_confirmed', 'amountType': 'fixed', 'amount': 50},
      );
      expect(
        const TeamRuleInput.percent(
          TeamTrigger.orderDelivered,
          5,
          productIds: ['p1'],
        ).toJson(),
        {
          'trigger': 'order_delivered',
          'amountType': 'percent',
          'percent': 5,
          'percentBase': 'products',
          'productIds': ['p1'],
        },
      );
      expect(
        const TeamRuleInput.fixed(
          TeamTrigger.orderReturned,
          -50,
        ).toJson()['amount'],
        -50,
      );
    },
  );

  test('staff: balance, advance, plan and month totals', () {
    final s = TeamStaff.fromJson({
      'id': 'st1',
      'userId': 'u1',
      'name': 'Amina',
      'job': 'confirmer',
      'planId': 'pl1',
      'plan': {'id': 'pl1', 'name': 'Agents'},
      'status': 'active',
      'currency': 'DZD',
      'owner': false,
      'member': true,
      'balance': -500,
      'earned': 3000,
      'paid': 3500,
      'month': {
        'earned': 1200,
        'byType': {'commission': 1200, 'payout': -3500},
      },
      'salary': {
        'recurringId': 'rc1',
        'amount': 30000,
        'frequency': 'monthly',
        'every': 1,
        'startsOn': '2026-12-01',
        'endsOn': null,
        'nextDueOn': '2027-01-01',
      },
      'rules': [
        {
          'id': 'r1',
          'trigger': 'order_returned',
          'amountType': 'fixed',
          'amount': -50,
          'percent': 0,
          'percentBase': 'products',
          'effectiveFrom': '2026-11-01T00:00:00Z',
          'effectiveTo': null,
        },
      ],
    });
    expect(s.balance, -500);
    expect(s.planName, 'Agents');
    expect(s.job, TeamJob.confirmer);
    expect(s.monthEarned, 1200);
    expect(s.monthByType['payout'], -3500);
    expect(s.rules.single.trigger, TeamTrigger.orderReturned);
    expect(s.rules.single.amount, -50);
    expect(TeamJob.values.map((j) => j.name), contains('packer'));
    expect(s.salary?.amount, 30000);
    expect(s.salary?.frequency, RecurringFrequency.monthly);
    expect(s.salary?.nextDueOn, '2027-01-01');
  });

  test('pay posts amount, wallet and key; list sums what is owed', () async {
    final dio = Dio(BaseOptions(baseUrl: 'https://t.test/v1'));
    final seen = <String, Object?>{};
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (o, h) {
          seen['${o.method} ${o.path}'] = o.data;
          final data = o.path.endsWith('/team')
              ? {
                  'period': '2026-12',
                  'staff': [
                    {'id': 'a', 'name': 'A', 'balance': 1000},
                    {'id': 'b', 'name': 'B', 'balance': -200},
                  ],
                }
              : {
                  'id': '9',
                  'type': 'payout',
                  'amount': -1500,
                  'at': '2026-12-01T00:00:00Z',
                  'period': '2026-12',
                  'payoutId': 'po1',
                };
          h.resolve(Response(requestOptions: o, statusCode: 200, data: data));
        },
      ),
    );
    final team = TeamRepository(client: dio);
    final entry = await team.pay(
      's1',
      'st1',
      amount: 1500,
      key: 'k-123456789',
      financialAccountId: 'w1',
    );
    expect(seen['POST /stores/s1/team/staff/st1/payouts'], {
      'amount': 1500,
      'key': 'k-123456789',
      'financialAccountId': 'w1',
    });
    expect(entry.amount, -1500);
    expect(entry.payoutId, 'po1');
    final list = await team.list('s1');
    expect(list.totalOwed, 800, reason: 'advances count against it');
  });
}
