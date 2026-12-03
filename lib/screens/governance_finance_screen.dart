import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'financial_dashboard_screen.dart';
import 'provider_management_screen.dart';
import 'admin_dashboard_screen.dart';

class GovernanceFinanceScreen extends StatelessWidget {
  const GovernanceFinanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Governança e sustentabilidade')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Crescer com responsabilidade.',
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800, color: AppTheme.wine),
            ),
            const SizedBox(height: 8),
            const Text(
              'Esta área apresenta as regras de operação e o modelo financeiro planejados. É um documento demonstrativo, não uma certificação jurídica nem uma operação comercial ativa.',
              style: TextStyle(color: Colors.black54, height: 1.4),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const FinancialDashboardScreen())),
                icon: const Icon(Icons.analytics_outlined),
                label: const Text('Abrir painel financeiro demonstrativo'),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AdminDashboardScreen())),
                icon: const Icon(Icons.admin_panel_settings_outlined),
                label: const Text('Abrir central administrativa demonstrativa'),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProviderManagementScreen())),
                icon: const Icon(Icons.business_center_outlined),
                label: const Text('Abrir gestão demonstrativa de prestadores'),
              ),
            ),
            const SizedBox(height: 12),
            _heading('Governança e conformidade'),
            _item(
              Icons.privacy_tip_outlined,
              'Proteção de dados — LGPD',
              'Coletar somente o necessário, definir finalidade e base legal, limitar acessos, proteger dados e oferecer canais para os direitos dos titulares.',
            ),
            _item(
              Icons.policy_outlined,
              'Transparência com o consumidor',
              'Apresentar identidade da empresa, condições, preço total, regras de cancelamento, suporte e limites de cada serviço antes da contratação.',
            ),
            _item(
              Icons.verified_user_outlined,
              'Parceiros verificados',
              'Validar identidade empresarial e profissional, registros e licenças exigíveis para cada atividade, seguro quando adequado e contrato com responsabilidades claras.',
            ),
            _item(
              Icons.account_balance_outlined,
              'Integrações públicas',
              'Não representar órgãos públicos nem prometer acionamento oficial sem autorização, canal técnico validado e acordo aplicável.',
            ),
            _item(
              Icons.security_outlined,
              'Segurança e incidentes',
              'Controle de acesso, criptografia, cópias de segurança, trilhas de auditoria, plano de resposta e procedimento de comunicação de incidentes.',
            ),
            const SizedBox(height: 18),
            _heading('Modelo financeiro planejado'),
            Card(
              child: Column(
                children: [
                  _financeRow('Proteção essencial', 'Gratuito', 'Acesso básico e informações públicas.'),
                  const Divider(height: 1),
                  _financeRow('WOMAN Premium', 'Assinatura opcional', 'Recursos adicionais, como contatos de confiança, com preço e cancelamento claros.'),
                  const Divider(height: 1),
                  _financeRow('Serviços de parceiros', 'Comissão transparente', 'O preço, a parte do prestador e a remuneração da plataforma serão informados antes da compra.'),
                  const Divider(height: 1),
                  _financeRow('Serviços empresariais', 'Receita contratual', 'Possíveis soluções para organizações, somente após contratos e análise jurídica.'),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Card(
              color: AppTheme.blush,
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Exemplo ilustrativo de divisão', style: TextStyle(fontWeight: FontWeight.w800, color: AppTheme.wine)),
                    SizedBox(height: 8),
                    Text('Em uma contratação hipotética de R$ 100, a tela de pagamento deverá mostrar antecipadamente quanto corresponde ao prestador, à plataforma, às taxas e aos tributos aplicáveis. Nenhuma porcentagem foi definida.'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            _heading('Controles financeiros obrigatórios no produto'),
            _bullet('Registro individual de cada cobrança, estorno, reembolso e repasse.'),
            _bullet('Conciliação automática entre pedidos, pagamentos e valores recebidos.'),
            _bullet('Comprovantes e demonstrativos para usuário e prestador.'),
            _bullet('Separação contábil entre receita da plataforma e valores de terceiros.'),
            _bullet('Análise tributária e contratual antes de escolher o modelo de comissão.'),
            _bullet('Usar provedor de pagamento habilitado para marketplace e divisão de recebíveis; não manter dinheiro de terceiros em conta própria sem enquadramento adequado.'),
            const SizedBox(height: 16),
            const Text(
              'Antes de operar, será necessária revisão por profissionais de direito, contabilidade e segurança da informação. O enquadramento depende das atividades efetivamente realizadas e dos contratos.',
              style: TextStyle(fontSize: 12, color: Colors.black54, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }

  Widget _heading(String value) => Padding(
        padding: const EdgeInsets.only(bottom: 10, top: 8),
        child: Text(value, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: AppTheme.wine)),
      );

  Widget _item(IconData icon, String title, String description) => Card(
        margin: const EdgeInsets.only(bottom: 10),
        child: ListTile(
          isThreeLine: true,
          leading: CircleAvatar(backgroundColor: AppTheme.blush, foregroundColor: AppTheme.wine, child: Icon(icon)),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700, color: AppTheme.wine)),
          subtitle: Text(description),
        ),
      );

  Widget _financeRow(String title, String model, String description) => Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w800, color: AppTheme.wine)),
            const SizedBox(height: 3),
            Text(model, style: const TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 3),
            Text(description, style: const TextStyle(color: Colors.black54)),
          ],
        ),
      );

  Widget _bullet(String value) => Padding(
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
