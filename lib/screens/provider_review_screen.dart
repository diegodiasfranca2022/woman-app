import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

enum ReviewStatus { received, reviewing, approvedDemo, suspended }

class _ReviewRecord {
  _ReviewRecord(this.name, this.category, this.region, this.status, this.note);
  final String name;
  final String category;
  final String region;
  ReviewStatus status;
  String note;
}

class ProviderReviewScreen extends StatefulWidget {
  const ProviderReviewScreen({super.key});

  @override
  State<ProviderReviewScreen> createState() => _ProviderReviewScreenState();
}

class _ProviderReviewScreenState extends State<ProviderReviewScreen> {
  final List<_ReviewRecord> _records = [
    _ReviewRecord('Parceiro demonstrativo A', 'Apoio psicológico', 'Região a definir', ReviewStatus.received, 'Cadastro recebido; documentação não conferida.'),
    _ReviewRecord('Parceiro demonstrativo B', 'Orientação jurídica', 'Região a definir', ReviewStatus.reviewing, 'Análise ilustrativa em andamento.'),
    _ReviewRecord('Parceiro demonstrativo C', 'Apoio social', 'Região a definir', ReviewStatus.suspended, 'Exemplo de cadastro suspenso.'),
  ];

  String _label(ReviewStatus status) {
    switch (status) {
      case ReviewStatus.received: return 'Recebido';
      case ReviewStatus.reviewing: return 'Em análise';
      case ReviewStatus.approvedDemo: return 'Aprovado (demo)';
      case ReviewStatus.suspended: return 'Suspenso';
    }
  }

  Color _color(ReviewStatus status) {
    switch (status) {
      case ReviewStatus.received: return Colors.orange.shade800;
      case ReviewStatus.reviewing: return Colors.blue.shade800;
      case ReviewStatus.approvedDemo: return Colors.green.shade800;
      case ReviewStatus.suspended: return AppTheme.wine;
    }
  }

  Future<void> _changeStatus(_ReviewRecord record, ReviewStatus next, String note) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmar alteração demonstrativa?'),
        content: Text('O status de ${record.name} será alterado para “${_label(next)}”. Isso não aprova nem suspende um prestador real.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancelar')),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('Confirmar')),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      setState(() {
        record.status = next;
        record.note = note;
      });
    }
  }

  Widget _recordCard(_ReviewRecord record) {
    final color = _color(record.status);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            const CircleAvatar(backgroundColor: AppTheme.blush, foregroundColor: AppTheme.wine, child: Icon(Icons.business_center_outlined)),
            const SizedBox(width: 10),
            Expanded(child: Text(record.name, style: const TextStyle(fontWeight: FontWeight.w800, color: AppTheme.wine))),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
              decoration: BoxDecoration(color: color.withOpacity(0.10), borderRadius: BorderRadius.circular(20)),
              child: Text(_label(record.status), style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w700)),
            ),
          ]),
          const SizedBox(height: 10),
          Text(record.category, style: const TextStyle(fontWeight: FontWeight.w600)),
          Text(record.region, style: const TextStyle(color: Colors.black54, fontSize: 12)),
          const SizedBox(height: 8),
          Text(record.note, style: const TextStyle(fontSize: 12, color: Colors.black54)),
          const SizedBox(height: 12),
          Wrap(spacing: 8, runSpacing: 8, children: [
            if (record.status == ReviewStatus.received)
              OutlinedButton(
                onPressed: () => _changeStatus(record, ReviewStatus.reviewing, 'Encaminhado para análise humana (demonstração).'),
                child: const Text('Iniciar análise'),
              ),
            if (record.status == ReviewStatus.reviewing)
              ElevatedButton(
                onPressed: () => _changeStatus(record, ReviewStatus.approvedDemo, 'Aprovação ilustrativa. Nenhuma verificação real foi feita.'),
                child: const Text('Simular aprovação'),
              ),
            if (record.status != ReviewStatus.suspended)
              TextButton(
                onPressed: () => _changeStatus(record, ReviewStatus.suspended, 'Suspensão ilustrativa; em produção exige motivo, registro e revisão.'),
                child: const Text('Simular suspensão'),
              ),
            if (record.status == ReviewStatus.suspended)
              OutlinedButton(
                onPressed: () => _changeStatus(record, ReviewStatus.reviewing, 'Retornado à análise ilustrativa; não reativa acesso real.'),
                child: const Text('Retornar à análise'),
              ),
          ]),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Análise de credenciamento')),
      body: SafeArea(
        child: ListView(padding: const EdgeInsets.all(20), children: [
          const Text('Revisão humana antes da ativação', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppTheme.wine)),
          const SizedBox(height: 8),
          const Text('A equipe responsável deverá conferir cada cadastro, registrar evidências e justificar decisões. Não existe aprovação automática nesta proposta.', style: TextStyle(color: Colors.black54, height: 1.4)),
          const SizedBox(height: 16),
          Card(
            color: AppTheme.blush,
            child: const Padding(
              padding: EdgeInsets.all(15),
              child: Text('IMPORTANTE: esta tela usa registros fictícios e alterações somente em memória. Não recebe documentos, não consulta conselhos profissionais, não valida licenças e não concede acesso ao marketplace.', style: TextStyle(color: AppTheme.wine, fontWeight: FontWeight.w600, height: 1.4)),
            ),
          ),
          const SizedBox(height: 14),
          const Text('Fila demonstrativa', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: AppTheme.wine)),
          const SizedBox(height: 10),
          ..._records.map(_recordCard),
          const SizedBox(height: 10),
          const Text('Checklist mínimo para a operação real', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: AppTheme.wine)),
          const SizedBox(height: 10),
          _check('Identidade e poderes de representação conferidos por canal seguro.'),
          _check('Registros, licenças e habilitações consultados em fontes oficiais, quando aplicável.'),
          _check('Escopo, limites, preço, região e disponibilidade revisados.'),
          _check('Contrato, responsabilidades, seguros e regras de cancelamento avaliados.'),
          _check('Aviso de privacidade, base legal, retenção e controles de acesso definidos.'),
          _check('Aprovação por pessoa autorizada, com justificativa e trilha de auditoria.'),
          _check('Rotina de revalidação, reclamações, incidentes e suspensão estabelecida.'),
          const SizedBox(height: 12),
          const Text('Antes do lançamento, o fluxo deverá ser validado juridicamente e adaptado às regras específicas de cada categoria profissional e serviço.', style: TextStyle(fontSize: 12, color: Colors.black54, height: 1.4)),
        ]),
      ),
    );
  }

  Widget _check(String value) => Padding(
    padding: const EdgeInsets.only(bottom: 9),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Icon(Icons.check_circle_outline, color: AppTheme.antiqueRose, size: 19),
      const SizedBox(width: 9),
      Expanded(child: Text(value, style: const TextStyle(height: 1.35))),
    ]),
  );
}
