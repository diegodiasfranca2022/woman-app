import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'financial_dashboard_screen.dart';
import 'occurrence_history_screen.dart';
import 'provider_management_screen.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Central administrativa')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Visão geral da operação',
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800, color: AppTheme.wine),
            ),
            const SizedBox(height: 8),
            const Text(
              'Painel interno demonstrativo. Os indicadores são exemplos fictícios, não representam usuários, ocorrências, prestadores ou valores reais.',
              style: TextStyle(color: Colors.black54, height: 1.4),
            ),
            const SizedBox(height: 18),
            const _DemoNotice(),
            const SizedBox(height: 18),
            const Text('Indicadores ilustrativos', style: TextStyle(fontWeight: FontWeight.w800, color: AppTheme.wine, fontSize: 17)),
            const SizedBox(height: 10),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.55,
              children: const [
                _MetricTile(label: 'Contas cadastradas', value: '—', icon: Icons.people_outline),
                _MetricTile(label: 'Ocorrências abertas', value: '—', icon: Icons.assignment_outlined),
                _MetricTile(label: 'Prestadores em análise', value: '—', icon: Icons.business_center_outlined),
                _MetricTile(label: 'Alertas de auditoria', value: '—', icon: Icons.fact_check_outlined),
              ],
            ),
            const SizedBox(height: 20),
            const Text('Módulos administrativos', style: TextStyle(fontWeight: FontWeight.w800, color: AppTheme.wine, fontSize: 17)),
            const SizedBox(height: 10),
            _module(
              context,
              icon: Icons.people_outline,
              title: 'Gestão de usuários',
              description: 'Planejamento de perfis, solicitações de suporte e direitos de privacidade.',
              onTap: () => _showPlaceholder(context, 'Gestão de usuários', 'Este módulo ainda será desenvolvido. A versão real exigirá autenticação, permissões no servidor e acesso mínimo necessário.'),
            ),
            _module(
              context,
              icon: Icons.business_center_outlined,
              title: 'Gestão de prestadores',
              description: 'Credenciamento, documentação, categorias e suspensão.',
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProviderManagementScreen())),
            ),
            _module(
              context,
              icon: Icons.history,
              title: 'Ocorrências e encaminhamentos',
              description: 'Histórico, estados, confirmações e falhas de integração.',
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const OccurrenceHistoryScreen())),
            ),
            _module(
              context,
              icon: Icons.account_balance_wallet_outlined,
              title: 'Financeiro e comissões',
              description: 'Conciliação, repasses, reembolsos, taxas e relatórios.',
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const FinancialDashboardScreen())),
            ),
            _module(
              context,
              icon: Icons.security_outlined,
              title: 'Segurança e auditoria',
              description: 'Acessos administrativos, alterações críticas e incidentes.',
              onTap: () => _showPlaceholder(context, 'Segurança e auditoria', 'A trilha real deverá ser registrada no servidor, protegida contra alteração indevida e acessível somente a pessoas autorizadas.'),
            ),
            const SizedBox(height: 16),
            const Text(
              'Requisito para produção: não proteger este painel apenas escondendo o botão no aplicativo. Toda autenticação e autorização deverá ser validada no servidor, com privilégios mínimos, autenticação reforçada para ações sensíveis, expiração de sessão e auditoria.',
              style: TextStyle(fontSize: 12, color: Colors.black54, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }

  Widget _module(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
    required VoidCallback onTap,
  }) =>
      Card(
        margin: const EdgeInsets.only(bottom: 10),
        child: ListTile(
          onTap: onTap,
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          leading: CircleAvatar(backgroundColor: AppTheme.blush, foregroundColor: AppTheme.wine, child: Icon(icon)),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700, color: AppTheme.wine)),
          subtitle: Text(description),
          trailing: const Icon(Icons.chevron_right, color: AppTheme.antiqueRose),
        ),
      );

  void _showPlaceholder(BuildContext context, String title, String message) {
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

class _DemoNotice extends StatelessWidget {
  const _DemoNotice();

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppTheme.blush,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppTheme.antiqueRose.withOpacity(0.45)),
        ),
        child: const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.info_outline, color: AppTheme.wine),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'Demonstração sem dados reais, login administrativo, conexão com servidor ou funções operacionais.',
                style: TextStyle(color: AppTheme.wine, height: 1.35, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      );
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({required this.label, required this.value, required this.icon});

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: AppTheme.antiqueRose),
              Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppTheme.wine)),
              Text(label, style: const TextStyle(fontSize: 11, color: Colors.black54)),
            ],
          ),
        ),
      );
}
