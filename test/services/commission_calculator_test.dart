import 'package:flutter_test/flutter_test.dart';
import '../../lib/services/commission_calculator.dart';

void main() {
  group('CommissionCalculator', () {
    test('splits a service amount using basis points', () {
      final result = CommissionCalculator.calculate(
        grossAmountCents: 10000,
        commissionBasisPoints: 1500,
      );

      expect(result.grossAmountCents, 10000);
      expect(result.commissionCents, 1500);
      expect(result.providerShareCents, 8500);
    });

    test('keeps the split in whole cents', () {
      final result = CommissionCalculator.calculate(
        grossAmountCents: 999,
        commissionBasisPoints: 1250,
      );

      expect(result.commissionCents, 124);
      expect(
        result.commissionCents + result.providerShareCents,
        result.grossAmountCents,
      );
    });

    test('rejects a commission above 100 percent', () {
      expect(
        () => CommissionCalculator.calculate(
          grossAmountCents: 1000,
          commissionBasisPoints: 10001,
        ),
        throwsArgumentError,
      );
    });

    test('calculates refund split at the original commission rate', () {
      final result = CommissionCalculator.calculateRefund(
        refundAmountCents: 5000,
        originalCommissionBasisPoints: 1500,
      );

      expect(result.commissionCents, 750);
      expect(result.providerShareCents, 4250);
    });
  });
}
