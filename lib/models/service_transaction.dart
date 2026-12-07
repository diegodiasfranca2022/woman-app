enum ServiceTransactionStatus {
  awaitingPayment,
  paid,
  inProgress,
  completed,
  cancelled,
  refundPending,
  partiallyRefunded,
  refunded,
  disputed,
}

class ServiceTransaction {
  const ServiceTransaction({
    required this.id,
    required this.userId,
    required this.providerId,
    required this.serviceId,
    required this.grossAmountCents,
    required this.commissionBasisPoints,
    required this.status,
    required this.createdAt,
    this.updatedAt,
    this.refundedAmountCents = 0,
    this.currency = 'BRL',
  })  : assert(grossAmountCents >= 0),
        assert(commissionBasisPoints >= 0 && commissionBasisPoints <= 10000),
        assert(refundedAmountCents >= 0),
        assert(refundedAmountCents <= grossAmountCents);

  final String id;
  final String userId;
  final String providerId;
  final String serviceId;
  final int grossAmountCents;
  /// 100 basis points = 1%. Persist the agreed rate at purchase time.
  final int commissionBasisPoints;
  final ServiceTransactionStatus status;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final int refundedAmountCents;
  final String currency;

  int get commissionCents =>
      (grossAmountCents * commissionBasisPoints) ~/ 10000;

  int get providerGrossShareCents =>
      grossAmountCents - commissionCents;

  int get remainingAmountCents =>
      grossAmountCents - refundedAmountCents;

  ServiceTransaction copyWith({
    ServiceTransactionStatus? status,
    DateTime? updatedAt,
    int? refundedAmountCents,
  }) {
    return ServiceTransaction(
      id: id,
      userId: userId,
      providerId: providerId,
      serviceId: serviceId,
      grossAmountCents: grossAmountCents,
      commissionBasisPoints: commissionBasisPoints,
      status: status ?? this.status,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      refundedAmountCents:
          refundedAmountCents ?? this.refundedAmountCents,
      currency: currency,
    );
  }
}

/// A ledger entry records a financial event without overwriting history.
class FinancialLedgerEntry {
  const FinancialLedgerEntry({
    required this.id,
    required this.transactionId,
    required this.type,
    required this.amountCents,
    required this.createdAt,
    this.externalReference,
    this.note,
  }) : assert(amountCents >= 0);

  final String id;
  final String transactionId;
  final FinancialLedgerEntryType type;
  final int amountCents;
  final DateTime createdAt;
  final String? externalReference;
  final String? note;
}

enum FinancialLedgerEntryType {
  paymentCaptured,
  commissionAccrued,
  providerPayableAccrued,
  refundIssued,
  chargeback,
  providerPayout,
  payoutReversed,
  adjustment,
}
