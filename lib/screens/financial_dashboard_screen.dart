import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class FinancialDashboardScreen extends StatelessWidget {
  const FinancialDashboardScreen({super.key});

  // Valores inteiramente fictícios para validar a apresentação do painel.
  static const double gross = 1000.00;
  static const double providerAmount = 800.00;
  static const double platformCommission = 200.00;
  static const double processingFees = 30.00;
  static const double platformBeforeTaxes = platformCommission - processingFees;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Painel financeiro')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Visão financeira demonstrativa',
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800, color: AppTheme.wine),
            ),
            const SizedBox(height: 8),
            const Text(
              'Cenário fictício para planejar controles. Não representa vendas, pagamentos, comissões ou receitas reais do WOMAN.',
              style: TextStyle(color: Colors.black54, height: 1.4),
            ),
            const SizedBox(height: 18),
            _metric('Volume bruto hipotético', gross, Icons.shopping_bag_outlined),
            _metric('Repasse hipotético ao prestador', providerAmount, Icons.handshake_outlined),
            _metric('Comissão hipotética da plataforma', platformCommission, Icons.account_balance_wallet_outlined),
            _metric('Taxas hipotéticas do pagamento', processingFees, Icons.credit_card_outlined),
            _metric('Saldo da plataforma antes de tributos', platformBeforeTaxes, Icons.calculate_outlined),
            const SizedBox(height: 14),
            Card(
              color: AppTheme.blush,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Exemplo de conciliação', style: TextStyle(fontWeight: FontWeight.w800, color: AppTheme.wine)),
                    SizedBox(height: 8),
                    Text('R$ 1.000,00 de volume bruto − R$ 800,00 do prestador − R$ 30,00 de taxas = R$ 170,00 antes de tributos e demais despesas.'),
                    SizedBox(height: 8),
                    Text('A comissão de R$ 200,00 é a diferença entre o valor bruto e o repasse ao prestador neste exemplo. Os percentuais não foram aprovados nem definidos.', style: TextStyle(fontSize: 12, color: Colors.black54)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            const Text('Indicadores que o painel real deverá acompanhar', style: TextStyle(fontWeight: FontWeight.w800, color: AppTheme.wine)),
            const SizedBox(height: 10),
            _bullet('Vendas aprovadas, pendentes, canceladas e reembolsadas.'),
            _bullet('Comissões devidas, pagas e em conciliação.'),
            _bullet('Taxas do provedor de pagamento e custos operacionais.'),
            _bullet('Tributos provisionados e resultado líquido após despesas.'),
            _bullet('Divergências, falhas de repasse e histórico de auditoria.'),
            const SizedBox(height: 14),
            const Text(
              'Acesso administrativo real deverá exigir autenticação forte, permissões por função, registro de auditoria e segregação de dados. Nenhum pagamento está conectado nesta versão.',
              style: TextStyle(fontSize: 12, color: Colors.black54, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }

  Widget _metric(String label, double value, IconData icon) => Card(
        margin: const EdgeInsets.only(bottom: 10),
        child: ListTile(
          leading: CircleAvatar(backgroundColor: AppTheme.blush, foregroundColor: AppTheme.wine, child: Icon(icon)),
          title: Text(label, style: const TextStyle(fontSize: 13, color: Colors.black54)),
          subtitle: Text(
            'R\$ ${value.toStringAsFixed(2).replaceAll('.', ',')}',
            style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w800, color: AppTheme.wine),
          ),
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
