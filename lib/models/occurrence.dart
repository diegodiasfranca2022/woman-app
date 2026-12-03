/// Modelo demonstrativo de acompanhamento de ocorrências do WOMAN.
///
/// Não representa um registro real: ainda não há banco de dados,
/// autenticação, envio de alertas ou integração com serviços externos.
enum OccurrenceStatus {
  draft,
  registered,
  referralRequested,
  receiptConfirmed,
  serviceConfirmed,
  closed,
  integrationFailed,
}

class OccurrenceRecord {
  final String id;
  final String category;
  final String statusLabel;
  final String description;
  final String updatedAt;
  final OccurrenceStatus status;

  const OccurrenceRecord({
    required this.id,
    required this.category,
    required this.statusLabel,
    required this.description,
    required this.updatedAt,
    required this.status,
  });
}
