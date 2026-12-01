import 'package:feeef/finance/models/finance_models.dart';
import 'package:test/test.dart';

void main() {
  group('payout types', () {
    test('team payouts point at their Team profile', () {
      final p = FinancePayout.fromJson({
        'id': 'po1',
        'projectId': 'p1',
        'payoutType': 'team',
        'beneficiaryName': 'Sara',
        'amountDue': 1500,
        'amountPaid': 1500,
        'amountRemaining': 0,
        'teamStaffId': 'st1',
      });
      expect(p.isTeam, isTrue);
      expect(p.teamStaffId, 'st1');
      expect(isTeamPayoutType('team'), isTrue);
      expect(isTeamPayoutType('provider'), isFalse);
      expect(isOtherPayoutType('provider'), isTrue);
      expect(isOtherPayoutType('misc_charges'), isTrue);
      expect(kTeamPayoutTypeFilter, 'team');
      expect(kOtherPayoutTypeFilter, 'other');
    });
  });
}
