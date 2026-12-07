import '../models/service_transaction.dart';

class CommissionBreakdown {
  const CommissionBreakdown({
    required this.grossAmountCents,
    required this.commissionCents,
    required this.providerShareCents,
    required this.basisPoints,
  });

  final int grossAmountCents;
  final int commissionCents;
  final int providerShareCents;
  final int basisPoints;
}

class CommissionCalculator {
  const CommissionCalculator._();

  /// Calculates the split using integer cents to avoid floating-point money.
  static CommissionBreakdown calculate({
    required int grossAmountCents,
    required int commissionBasisPoints,
  }) {
    if (grossAmountCents < 0) {
      throw ArgumentError.value(grossAmountCents, 'grossAmountCents');
    }
    if (commissionBasisPoints < 0 || commissionBasisPoints > 10000) {
      throw ArgumentError.value(
        commissionBasisPoints,
        'commissionBasisPoints',
      );
    }

    final commission =
        (grossAmountCents * commissionBasisPoints) ~/ 10000;

    return CommissionBreakdown(
      grossAmountCents: grossAmountCents,
      commissionCents: commission,
      providerShareCents: grossAmountCents - commission,
      basisPoints: commissionBasisPoints,
    );
  }

  /// Calculates a proportional refund split. The payment provider remains
  /// responsible for executing and confirming the actual refund.
  static CommissionBreakdown calculateRefund({
    required int refundAmountCents,
    required int originalCommissionBasisPoints,
  }) {
    return calculate(
      grossAmountCents: refundAmountCents,
      commissionBasisPoints: originalCommissionBasisPoints,
    );
  }
}
