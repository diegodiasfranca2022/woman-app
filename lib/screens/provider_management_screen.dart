import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'provider_registration_screen.dart';
import 'provider_review_screen.dart';

enum ProviderStatus { pending, underReview, approvedDemo, suspended }

class ProviderRecord {
  const ProviderRecord({
    required this.name,
    required this.category,
    required this.region,
    required this.status,
    required this.documents,
  });

  final String name;
  final String category;
  final String region;
  final ProviderStatus status;
  final String documents;
}

class ProviderManagementScreen extends StatelessWidget {
  const ProviderManagementScreen({super.key});

  // Registros fictícios: não representam pessoas ou empresas reais.
  static const List<ProviderRecord> examples = [
    ProviderRecord(
      name: 'Parceiro demonstrativo A',
      category: 'Apoio psicológico',
      region: 'Atuação a definir',
      status: ProviderStatus.pending,
      documents: 'Documentos ainda não analisados',
    ),
    ProviderRecord(
      name: 'Parceiro demonstrativo B',
      category: 'Orientação jurídica',
      region: 'Atuação a definir',
      status: ProviderStatus.underReview,
      documents: 'Análise documental ilustrativa',
    ),
    ProviderRecord(
      name: 'Parceiro demonstrativo C',
      category: 'Apoio social',
      region: 'Atuação a definir',
      status: ProviderStatus.suspended,
      documents: 'Cadastro demonstrativo suspenso',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gestão de prestadores')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Credenciamento com responsabilidade.',
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800, color: AppTheme.wine),
            ),
            const SizedBox(height: 8),
            const Text(
              'Painel administrativo demonstrativo. Os nomes, regiões e situações abaixo são fictícios. Nenhum cadastro ou documento real é recebido nesta versão.',
              style: TextStyle(color: Colors.black54, height: 1.4),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const ProviderRegistrationScreen()),
                ),
                icon: const Icon(Icons.person_add_alt_1),
                label: const Text('Solicitar credenciamento'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.wine,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const ProviderReviewScreen()),
                ),
                icon: const Icon(Icons.fact_check_outlined),
                label: const Text('Analisar credenciamentos'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppTheme.wine,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
            const SizedBox(height: 18),
            _sectionTitle('Categorias planejadas'),
            _category(Icons.psychology_outlined, 'Apoio psicológico', 'Somente profissionais com registro e habilitação aplicáveis.'),
            _category(Icons.gavel_outlined, 'Orientação jurídica', 'Profissionais regularmente habilitados, com escopo do serviço claro.'),
            _category(Icons.support_agent_outlined, 'Apoio social', 'Organizações e profissionais com atuação e responsabilidades verificadas.'),
            _category(Icons.local_hospital_outlined, 'Serviços de saúde', 'Exigem análise regulatória e comprovação das licenças pertinentes.'),
            _category(Icons.home_repair_service_outlined, 'Serviços particulares', 'Escopo, preço, qualificação e limites informados antes da contratação.'),
            const SizedBox(height: 16),
            _sectionTitle('Exemplos de cadastros'),
            ...examples.map(_providerCard),
            const SizedBox(height: 16),
            _sectionTitle('Etapas antes de liberar um prestador'),
            _check('Identificar pessoa física ou jurídica e representante autorizado.'),
            _check('Conferir registros profissionais, licenças e validade, quando exigidos.'),
            _check('Analisar escopo, preço, região, disponibilidade e limites do serviço.'),
            _check('Formalizar contrato, responsabilidades, proteção de dados e regras de cancelamento.'),
            _check('Definir canal de reclamação, auditoria, renovação e suspensão.'),
            const SizedBox(height: 16),
            Card(
              color: AppTheme.blush,
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'O selo “verificado” só poderá ser exibido após checagem real, documentada e atualizada. A verificação cadastral não garante qualidade futura, resultado do serviço ou ausência de riscos.',
                  style: TextStyle(height: 1.4, color: AppTheme.wine, fontWeight: FontWeight.w600),
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'A versão real deverá usar acesso administrativo protegido, coleta mínima de dados, armazenamento seguro, trilha de auditoria e prazos de retenção. Não solicitar documentos por esta tela demonstrativa.',
              style: TextStyle(fontSize: 12, color: Colors.black54, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }

  Widget _providerCard(ProviderRecord provider) => Card(
        margin: const EdgeInsets.only(bottom: 10),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const CircleAvatar(
                    backgroundColor: AppTheme.blush,
                    foregroundColor: AppTheme.wine,
                    child: Icon(Icons.business_center_outlined),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(provider.name, style: const TextStyle(fontWeight: FontWeight.w800, color: AppTheme.wine)),
                  ),
                  _status(provider.status),
                ],
              ),
              const SizedBox(height: 10),
              Text(provider.category, style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 3),
              Text(provider.region, style: const TextStyle(color: Colors.black54, fontSize: 12)),
              const SizedBox(height: 6),
              Text(provider.documents, style: const TextStyle(fontSize: 12, color: Colors.black54)),
            ],
          ),
        ),
      );

  Widget _status(ProviderStatus status) {
    final String label;
    final Color color;
    switch (status) {
      case ProviderStatus.pending:
        label = 'Pendente';
        color = Colors.orange.shade800;
        break;
      case ProviderStatus.underReview:
        label = 'Em análise';
        color = Colors.blue.shade800;
        break;
      case ProviderStatus.approvedDemo:
        label = 'Aprovado (demo)';
        color = Colors.green.shade800;
        break;
      case ProviderStatus.suspended:
        label = 'Suspenso';
        color = AppTheme.wine;
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(color: color.withOpacity(0.10), borderRadius: BorderRadius.circular(20)),
      child: Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: color)),
    );
  }

  Widget _sectionTitle(String value) => Padding(
        padding: const EdgeInsets.only(bottom: 10, top: 8),
        child: Text(value, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: AppTheme.wine)),
      );

  Widget _category(IconData icon, String title, String description) => Card(
        margin: const EdgeInsets.only(bottom: 8),
        child: ListTile(
          leading: CircleAvatar(backgroundColor: AppTheme.blush, foregroundColor: AppTheme.wine, child: Icon(icon)),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700, color: AppTheme.wine)),
          subtitle: Text(description),
        ),
      );

  Widget _check(String value) => Padding(
        padding: const EdgeInsets.only(bottom: 9),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.check_circle_outline, color: AppTheme.antiqueRose, size: 19),
            const SizedBox(width: 9),
            Expanded(child: Text(value, style: const TextStyle(height: 1.35))),
          ],
        ),
      );
}
