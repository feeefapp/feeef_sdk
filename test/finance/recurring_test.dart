import 'package:dio/dio.dart';
import 'package:feeef/finance/recurring.dart';
import 'package:test/test.dart';

/// `ff.finance.recurring` (feeef.all docs/team-pay/PLAN.md D15): wire shapes in and out.
void main() {
  test('create, pay with a key, list totals, to pay', () async {
    final dio = Dio(BaseOptions(baseUrl: 'https://t.test/v1'));
    final seen = <String, Object?>{};
    final item = {
      'id': 'rc1',
      'name': 'Rent',
      'amount': 20000,
      'frequency': 'monthly',
      'every': 1,
      'startsOn': '2026-12-05',
      'nextDueOn': '2027-01-05',
      'dueTotal': 20000,
      'paidTotal': 25000,
      'owed': -5000,
      'unpaidSince': null,
      'unpaidCount': 0,
      'dues': [
        {'id': 'd1', 'dueOn': '2026-12-05', 'amount': 20000, 'paid': true},
      ],
      'payments': [
        {'id': 'p1', 'amount': 25000, 'paidAt': '2026-12-06T10:00:00Z'},
      ],
    };
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (o, h) {
          seen['${o.method} ${o.path}'] = o.data;
          final Object data = switch (o.path) {
            '/finance/recurring' when o.method == 'GET' => {
              'data': [item],
              'totals': {'owed': 0, 'ahead': 5000, 'items': 0},
            },
            '/finance/reports/to-pay' => {
              'data': {
                'total': 61500,
                'suppliers': 10000,
                'recurring': 1500,
                'team': 50000,
                'teamPeople': 2,
              },
            },
            _ => {'data': item},
          };
          h.resolve(Response(requestOptions: o, statusCode: 200, data: data));
        },
      ),
    );
    final r = RecurringRepository(client: dio);
    await r.create(
      'p1',
      name: 'Rent',
      amount: 20000,
      frequency: RecurringFrequency.monthly,
      startsOn: '2026-12-05',
    );
    expect(seen['POST /finance/recurring'], {
      'projectId': 'p1',
      'name': 'Rent',
      'amount': 20000,
      'frequency': 'monthly',
      'every': 1,
      'startsOn': '2026-12-05',
    });
    final paid = await r.pay(
      'p1',
      'rc1',
      amount: 25000,
      key: 'k-123456789',
      financialAccountId: 'w1',
    );
    expect(seen['POST /finance/recurring/rc1/payments'], {
      'projectId': 'p1',
      'amount': 25000,
      'key': 'k-123456789',
      'financialAccountId': 'w1',
    });
    expect(paid.owed, -5000, reason: 'paid ahead');
    expect(paid.payments.single.amount, 25000);
    expect(paid.dues.single.paid, isTrue);
    expect(paid.unpaidCount, 0);
    expect(RecurringFrequency.parse('daily'), RecurringFrequency.daily);
    final list = await r.list('p1');
    expect(list.ahead, 5000);
    expect(list.items.single.isSalary, isFalse);
    final toPay = await r.toPay('p1');
    expect(toPay.total, 61500);
    expect(toPay.team, 50000);
    expect(toPay.teamPeople, 2);
  });
}
