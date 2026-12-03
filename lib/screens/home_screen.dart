import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'occurrence_screen.dart';
import 'profile_screen.dart';
import 'support_network_screen.dart';
import 'trusted_contacts_screen.dart';
import 'governance_finance_screen.dart';
import 'occurrence_history_screen.dart';
import 'provider_management_screen.dart';
import 'access_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('WOMAN', style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 2)),
        actions: [
          IconButton(
            tooltip: 'Perfil',
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AccessScreen())),
            icon: const Icon(Icons.account_circle_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
          children: [
            const Text('Sua segurança importa.', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800, color: AppTheme.wine)),
            const SizedBox(height: 6),
            const Text('Apoio e informação em um só lugar.', style: TextStyle(fontSize: 15, color: Colors.black54)),
            const SizedBox(height: 26),
            Center(
              child: InkWell(
                borderRadius: BorderRadius.circular(100),
                onTap: () => _showInfo(context, 'SOS demonstrativo', 'Esta versão ainda não envia alertas nem aciona serviços. Em uma emergência real, procure imediatamente os canais oficiais da sua região.'),
                child: Container(
                  width: 190,
                  height: 190,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppTheme.wine,
                    border: Border.all(color: AppTheme.roseGold, width: 5),
                    boxShadow: const [BoxShadow(color: Color(0x33802D49), blurRadius: 18, offset: Offset(0, 8))],
                  ),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.shield_outlined, color: Colors.white, size: 58),
                      SizedBox(height: 5),
                      Text('SOS', style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w900, letterSpacing: 2)),
                      Text('DEMONSTRAÇÃO', style: TextStyle(color: Colors.white70, fontSize: 10, letterSpacing: 1.2)),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Center(child: Text('Toque para conhecer a demonstração', style: TextStyle(color: Colors.black45, fontSize: 12))),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const OccurrenceScreen()),
                ),
                icon: const Icon(Icons.assignment_outlined),
                label: const Text('Classificar uma situação'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppTheme.wine,
                  side: const BorderSide(color: AppTheme.antiqueRose),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
            const SizedBox(height: 16),
            _feature(context, Icons.shield_outlined, 'Proteção essencial', 'Informações e recursos básicos de segurança.'),
            _feature(context, Icons.people_outline, 'Rede de apoio', 'Canais públicos e serviços de apoio.', onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SupportNetworkScreen()))),
            _feature(context, Icons.favorite_border, 'Contatos de confiança', 'Rede pessoal e apresentação do Premium.', onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const TrustedContactsScreen()))),
            _feature(context, Icons.health_and_safety_outlined, 'Orientações', 'Conteúdos úteis para prevenção e preparação.'),
            _feature(context, Icons.account_balance_outlined, 'Governança e transparência', 'Regras, segurança e sustentabilidade financeira.', onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const GovernanceFinanceScreen()))),
            _feature(context, Icons.history, 'Acompanhamento de ocorrências', 'Histórico e etapas de cada solicitação.', onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const OccurrenceHistoryScreen()))),
            _feature(context, Icons.business_center_outlined, 'Gestão de prestadores', 'Categorias, credenciamento e situação dos parceiros.', onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProviderManagementScreen()))),
            const SizedBox(height: 12),
            const Text('WOMAN está em desenvolvimento. Recursos de acionamento real serão liberados somente após testes e integrações autorizadas.', textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: Colors.black54)),
          ],
        ),
      ),
    );
  }

  Widget _feature(BuildContext context, IconData icon, String title, String subtitle, {VoidCallback? onTap}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(backgroundColor: AppTheme.blush, foregroundColor: AppTheme.wine, child: Icon(icon)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700, color: AppTheme.wine)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right, color: AppTheme.antiqueRose),
        onTap: onTap ?? () => _showInfo(context, title, subtitle),
      ),
    );
  }

  void _showInfo(BuildContext context, String title, String message) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Fechar'))],
      ),
    );
  }
}
