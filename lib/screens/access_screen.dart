import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'profile_screen.dart';

class AccessScreen extends StatelessWidget {
  const AccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Acesso ao WOMAN')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            const CircleAvatar(
              radius: 42,
              backgroundColor: AppTheme.blush,
              child: Icon(Icons.shield_outlined, color: AppTheme.wine, size: 48),
            ),
            const SizedBox(height: 16),
            const Text(
              'Bem-vinda ao WOMAN',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: AppTheme.wine),
            ),
            const SizedBox(height: 8),
            const Text(
              'A tela de acesso está sendo preparada para cadastro e autenticação seguros.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54, height: 1.4),
            ),
            const SizedBox(height: 22),
            const _InactiveField(label: 'E-mail', icon: Icons.email_outlined),
            const SizedBox(height: 12),
            const _InactiveField(label: 'Senha', icon: Icons.lock_outline),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () => _showInfo(context, 'Recuperação de acesso', 'A recuperação será ativada quando o serviço de autenticação e a verificação de identidade estiverem configurados e testados.'),
                child: const Text('Esqueci minha senha'),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => _showInfo(context, 'Acesso em desenvolvimento', 'Nenhuma conta pode entrar nesta versão. O botão é demonstrativo e não envia e-mail ou senha.'),
                style: FilledButton.styleFrom(backgroundColor: AppTheme.wine, padding: const EdgeInsets.symmetric(vertical: 15)),
                child: const Text('Entrar (demonstração)'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => _showInfo(context, 'Cadastro em desenvolvimento', 'O cadastro será ativado somente depois de configurar autenticação, confirmação de e-mail, proteção contra abuso, política de privacidade e regras de acesso.'),
                style: OutlinedButton.styleFrom(foregroundColor: AppTheme.wine, side: const BorderSide(color: AppTheme.antiqueRose), padding: const EdgeInsets.symmetric(vertical: 15)),
                child: const Text('Criar conta'),
              ),
            ),
            const SizedBox(height: 18),
            Card(
              color: AppTheme.blush,
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Proteção essencial', style: TextStyle(fontWeight: FontWeight.w800, color: AppTheme.wine)),
                    SizedBox(height: 6),
                    Text('Acesso a informações públicas e orientações essenciais não deverá depender de assinatura Premium.'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextButton.icon(
              onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProfileScreen())),
              icon: const Icon(Icons.privacy_tip_outlined),
              label: const Text('Conhecer a área de perfil e privacidade'),
            ),
            const SizedBox(height: 12),
            const Text(
              'Não digite senhas nem dados pessoais nesta tela. Os campos estão desativados e não existe autenticação conectada.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.black54, height: 1.4),
            ),
          ],
        ),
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

class _InactiveField extends StatelessWidget {
  const _InactiveField({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) => TextField(
        enabled: false,
        decoration: InputDecoration(
          labelText: '$label (indisponível na demonstração)',
          prefixIcon: Icon(icon, color: AppTheme.antiqueRose),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        ),
      );
}
