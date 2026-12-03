import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool essentialConsent = false;
  bool optionalConsent = false;
  bool locationConsent = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cadastro e privacidade')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const CircleAvatar(
              radius: 38,
              backgroundColor: AppTheme.blush,
              child: Icon(Icons.person_outline, color: AppTheme.wine, size: 42),
            ),
            const SizedBox(height: 16),
            const Text(
              'Seu perfil WOMAN',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800, color: AppTheme.wine),
            ),
            const SizedBox(height: 8),
            const Text(
              'Esta é uma prévia da área de cadastro. Nenhuma informação digitada aqui é enviada ou armazenada.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54, height: 1.4),
            ),
            const SizedBox(height: 22),
            _sectionTitle('Dados básicos'),
            _demoField('Nome completo', Icons.person_outline),
            _demoField('E-mail', Icons.email_outlined, keyboardType: TextInputType.emailAddress),
            _demoField('Telefone', Icons.phone_outlined, keyboardType: TextInputType.phone),
            const SizedBox(height: 12),
            _sectionTitle('Privacidade e autorizações'),
            Card(
              child: Column(
                children: [
                  SwitchListTile(
                    value: essentialConsent,
                    activeColor: AppTheme.wine,
                    onChanged: (value) => setState(() => essentialConsent = value),
                    title: const Text('Li o aviso de privacidade'),
                    subtitle: const Text('A autorização final deverá explicar quais dados são necessários e por quê.'),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    value: optionalConsent,
                    activeColor: AppTheme.wine,
                    onChanged: (value) => setState(() => optionalConsent = value),
                    title: const Text('Serviços e comunicações opcionais'),
                    subtitle: const Text('Opcional; não deve ser condição para usar a proteção essencial.'),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    value: locationConsent,
                    activeColor: AppTheme.wine,
                    onChanged: (value) => setState(() => locationConsent = value),
                    title: const Text('Compartilhamento de localização'),
                    subtitle: const Text('Deverá ser explicado por finalidade, duração e destinatário antes de qualquer envio.'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => _showPreviewMessage(context),
                style: FilledButton.styleFrom(
                  backgroundColor: AppTheme.wine,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                child: const Text('Conferir escolhas (demonstração)'),
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'Não informe dados reais nesta versão. O cadastro definitivo exigirá política de privacidade, medidas de segurança, canal para exercer direitos previstos na LGPD e revisão jurídica.',
              style: TextStyle(fontSize: 12, color: Colors.black54, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String value) => Padding(
        padding: const EdgeInsets.only(bottom: 10, top: 8),
        child: Text(value, style: const TextStyle(fontWeight: FontWeight.w800, color: AppTheme.wine, fontSize: 16)),
      );

  Widget _demoField(String label, IconData icon, {TextInputType? keyboardType}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: '$label (exemplo)',
          prefixIcon: Icon(icon, color: AppTheme.antiqueRose),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
    );
  }

  void _showPreviewMessage(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Prévia das autorizações'),
        content: Text(
          'Aviso de privacidade: ${essentialConsent ? "marcado" : "não marcado"}\n'
          'Comunicações opcionais: ${optionalConsent ? "marcadas" : "não marcadas"}\n'
          'Localização: ${locationConsent ? "marcada" : "não marcada"}\n\n'
          'Estas escolhas existem somente nesta demonstração e não são gravadas.',
        ),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Fechar'))],
      ),
    );
  }
}
