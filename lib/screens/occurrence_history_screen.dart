import 'package:flutter/material.dart';
import '../models/occurrence.dart';
import '../theme/app_theme.dart';

class OccurrenceHistoryScreen extends StatelessWidget {
  const OccurrenceHistoryScreen({super.key});

  // Dados fictícios para demonstrar a tela. Nenhum caso real é armazenado.
  static const records = [
    OccurrenceRecord(
      id: 'WM-DEMO-0001',
      category: 'Orientação preventiva',
      statusLabel: 'Registrada na demonstração',
      description: 'Exemplo de registro local apenas ilustrativo.',
      updatedAt: 'Exemplo de atualização',
      status: OccurrenceStatus.registered,
    ),
    OccurrenceRecord(
      id: 'WM-DEMO-0002',
      category: 'Pedido de informação',
      statusLabel: 'Encaminhamento aguardando integração',
      description: 'Nenhum serviço foi contatado. A etapa demonstra como o sistema poderá acompanhar um pedido.',
      updatedAt: 'Exemplo de atualização',
      status: OccurrenceStatus.referralRequested,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Acompanhamento')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Histórico de ocorrências',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: AppTheme.wine),
            ),
            const SizedBox(height: 8),
            const Text(
              'No WOMAN completo, cada ocorrência terá um identificador e um histórico auditável das etapas.',
              style: TextStyle(color: Colors.black54, height: 1.4),
            ),
            const SizedBox(height: 18),
            for (final record in records) _recordCard(record),
            const SizedBox(height: 14),
            Card(
              color: AppTheme.blush,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Regra de transparência', style: TextStyle(fontWeight: FontWeight.w800, color: AppTheme.wine)),
                    SizedBox(height: 8),
                    Text(
                      'O aplicativo deverá diferenciar: ocorrência registrada, encaminhamento solicitado, recebimento confirmado e atendimento confirmado. Uma etapa nunca será exibida como concluída sem evidência correspondente.',
                      style: TextStyle(height: 1.4),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Esta é uma tela de protótipo. Os exemplos são fictícios; não existe envio, armazenamento seguro, acompanhamento em tempo real ou acionamento de emergência nesta versão.',
              style: TextStyle(fontSize: 12, color: Colors.black54, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }

  Widget _recordCard(OccurrenceRecord record) {
    final color = record.status == OccurrenceStatus.registered
        ? AppTheme.antiqueRose
        : AppTheme.roseGold;

    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.receipt_long_outlined, color: AppTheme.wine),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(record.id, style: const TextStyle(fontWeight: FontWeight.w800, color: AppTheme.wine)),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(record.category, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(color: color.withValues(alpha: 0.18), borderRadius: BorderRadius.circular(20)),
              child: Text(record.statusLabel, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppTheme.wine)),
            ),
            const SizedBox(height: 10),
            Text(record.description, style: const TextStyle(color: Colors.black54, height: 1.35)),
            const SizedBox(height: 10),
            Text(record.updatedAt, style: const TextStyle(fontSize: 11, color: Colors.black45)),
          ],
        ),
      ),
    );
  }
}
