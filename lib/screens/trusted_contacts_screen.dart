import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class TrustedContactsScreen extends StatelessWidget {
  const TrustedContactsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contatos de confiança')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Sua rede de confiança',
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800, color: AppTheme.wine),
            ),
            const SizedBox(height: 8),
            const Text(
              'Este espaço foi planejado para você escolher pessoas de confiança que poderão receber informações quando você autorizar.',
              style: TextStyle(color: Colors.black54, height: 1.4),
            ),
            const SizedBox(height: 20),
            Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: AppTheme.blush,
                  foregroundColor: AppTheme.wine,
                  child: Icon(Icons.person_outline),
                ),
                title: Text('Contato de exemplo'),
                subtitle: Text('Nenhuma pessoa foi cadastrada'),
                trailing: Icon(Icons.lock_outline, color: AppTheme.antiqueRose),
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () => _showInfo(context),
              icon: const Icon(Icons.person_add_alt_1),
              label: const Text('Adicionar contato (em breve)'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppTheme.wine,
                side: const BorderSide(color: AppTheme.antiqueRose),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
            const SizedBox(height: 22),
            Card(
              color: AppTheme.blush,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.stars_outlined, color: AppTheme.wine),
                        SizedBox(width: 8),
                        Text('WOMAN Premium', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.wine)),
                      ],
                    ),
                    SizedBox(height: 10),
                    Text('A proposta é oferecer contatos de confiança como recurso Premium opcional. A proteção essencial e o acesso às informações públicas continuarão gratuitos.'),
                    SizedBox(height: 12),
                    Text('Plano, preço e condições ainda serão definidos. Nenhuma cobrança está ativa nesta demonstração.', style: TextStyle(fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Antes do lançamento, será necessário definir consentimento de cada pessoa envolvida, controles para editar ou excluir contatos, proteção dos dados, regras de compartilhamento e procedimento para cancelar autorizações. Não informe dados reais nesta versão.',
              style: TextStyle(fontSize: 12, color: Colors.black54, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }

  void _showInfo(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cadastro indisponível'),
        content: const Text('A inclusão de contatos será liberada somente depois da implementação de armazenamento seguro, permissões claras e controles de privacidade. Esta tela não salva nem envia dados.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Entendi')),
        ],
      ),
    );
  }
}
