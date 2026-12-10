import 'package:feeef/finance/models/finance_models.dart';
import 'package:feeef/interfaces/helpers.dart';
import 'package:test/test.dart';

void main() {
  group('finance investors', () {
    test('investor parses numbers as strings and keeps the calendar day', () {
      final i = FinanceInvestor.fromJson({
        'id': 'inv1',
        'projectId': 'p1',
        'name': 'Amine',
        'sharePercent': '40.00',
        'openingCapital': '700.00',
        'openingAsOf': '2026-11-01',
        'status': 'left',
        'joinedOn': '2026-11-01T00:00:00.000+01:00',
        'leftOn': '2026-12-01',
        'createdAt': '2026-12-10T10:00:00.000Z',
        'updatedAt': '2026-12-10T10:00:00.000Z',
      });
      expect(i.sharePercent, 40);
      expect(i.openingCapital, 700);
      expect(i.isActive, isFalse);
      expect(i.joinedOn, DateTime(2026, 11, 1));
      expect(i.toJson()['joinedOn'], '2026-11-01');
    });

    test('transfer reads investor tag and equity kind', () {
      final t = FinanceTransfer.fromJson({
        'id': 't1',
        'projectId': 'p1',
        'amount': '460.00',
        'occurredAt': '2026-12-10T10:00:00.000Z',
        'type': 'withdraw',
        'fromAccountId': 'a1',
        'partyType': 'investor',
        'partyId': 'inv1',
        'equityKind': 'capital_return',
        'createdAt': '2026-12-10T10:00:00.000Z',
        'updatedAt': '2026-12-10T10:00:00.000Z',
      });
      expect(t.investorId, 'inv1');
      expect(t.equityKind, FinanceEquityKind.capitalReturn);
      expect(t.toJson()['equityKind'], 'capital_return');
      expect(t.toJson()['partyId'], 'inv1');
    });

    test('create sends investorId and equity kind, never the party', () {
      final json = const FinanceTransferCreate(
        projectId: 'p1',
        amount: 40,
        type: FinanceTransferType.withdraw,
        fromAccountId: 'a1',
        investorId: 'inv1',
        equityKind: FinanceEquityKind.profitPayout,
      ).toJson();
      expect(json['investorId'], 'inv1');
      expect(json['equityKind'], 'profit_payout');
      expect(json.containsKey('partyType'), isFalse);
      expect(json.containsKey('allowOverReturn'), isFalse);
    });

    test('update drops unset fields and clears listed ones', () {
      final json = const FinanceInvestorUpdate(
        status: FinanceInvestorStatus.left,
        setToNull: ['sharePercent'],
      ).toUpdateJson();
      expect(json, {'sharePercent': null, 'status': 'left'});
    });

    test('summary parses the check line', () {
      final s = FinanceInvestorsSummary.fromJson({
        'data': {
          'investors': [
            {
              'investor': {
                'id': 'inv1',
                'projectId': 'p1',
                'name': 'B',
                'joinedOn': '2026-12-01',
                'createdAt': '2026-12-10T10:00:00.000Z',
                'updatedAt': '2026-12-10T10:00:00.000Z',
              },
              'balance': {
                'capitalIn': 240,
                'profitTaken': 40,
                'profitUnpaidEstimate': 0,
              },
            },
          ],
          'totals': {'capitalIn': 540, 'profitTaken': 40, 'shareTotal': 100},
          'unassigned': {'capitalIn': 0, 'withdrawn': 0, 'net': 0},
          'position': {
            'cash': 600,
            'inventoryValuation': null,
            'accountsPayable': 0,
            'netPosition': null,
            'netProfitToDate': 100,
            'retainedProfit': 60,
            'explained': 600,
            'difference': null,
          },
        },
      });
      expect(s.investors.single.balance.capitalIn, 240);
      expect(s.investors.single.balance.sharePercent, isNull);
      expect(s.totalCapitalIn, 540);
      expect(s.netPosition, isNull);
      expect(s.difference, isNull);
      expect(s.explained, 600);
    });
  });
}
