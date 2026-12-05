import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ProviderRegistrationScreen extends StatefulWidget {
  const ProviderRegistrationScreen({super.key});

  @override
  State<ProviderRegistrationScreen> createState() => _ProviderRegistrationScreenState();
}

class _ProviderRegistrationScreenState extends State<ProviderRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _regionController = TextEditingController();
  final _descriptionController = TextEditingController();

  String _category = 'Apoio psicológico';
  bool _acceptTerms = false;
  bool _submitted = false;

  static const _categories = [
    'Apoio psicológico',
    'Orientação jurídica',
    'Apoio social',
    'Serviços de saúde',
    'Serviços particulares',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _regionController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  String? _required(String? value) {
    if (value == null || value.trim().isEmpty) return 'Preencha este campo.';
    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) return 'Informe um e-mail de contato.';
    if (!RegExp(r'^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$').hasMatch(value.trim())) {
      return 'Informe um e-mail válido.';
    }
    return null;
  }

  void _submitDemo() {
    if (!_formKey.currentState!.validate()) return;
    if (!_acceptTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Leia e aceite a declaração para continuar.')),
      );
      return;
    }
    setState(() => _submitted = true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Solicitar credenciamento')),
      body: SafeArea(
        child: _submitted ? _successView() : _formView(),
      ),
    );
  }

  Widget _formView() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Faça parte da rede WOMAN.',
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800, color: AppTheme.wine),
        ),
        const SizedBox(height: 8),
        const Text(
          'Informe dados profissionais básicos para uma futura análise. Nesta demonstração, as informações ficam apenas nesta tela e não são enviadas nem armazenadas.',
          style: TextStyle(color: Colors.black54, height: 1.4),
        ),
        const SizedBox(height: 18),
        Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _fieldLabel('Nome profissional ou empresarial'),
              TextFormField(
                controller: _nameController,
                validator: _required,
                textCapitalization: TextCapitalization.words,
                decoration: _decoration('Nome de divulgação'),
              ),
              const SizedBox(height: 14),
              _fieldLabel('E-mail profissional'),
              TextFormField(
                controller: _emailController,
                validator: _validateEmail,
                keyboardType: TextInputType.emailAddress,
                decoration: _decoration('contato@exemplo.com'),
              ),
              const SizedBox(height: 14),
              _fieldLabel('Categoria de serviço'),
              DropdownButtonFormField<String>(
                value: _category,
                isExpanded: true,
                decoration: _decoration('Selecione a categoria'),
                items: _categories.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
                onChanged: (value) {
                  if (value != null) setState(() => _category = value);
                },
              ),
              const SizedBox(height: 14),
              _fieldLabel('Região de atendimento'),
              TextFormField(
                controller: _regionController,
                validator: _required,
                decoration: _decoration('Cidade/UF ou atendimento remoto'),
              ),
              const SizedBox(height: 14),
              _fieldLabel('Descrição do serviço'),
              TextFormField(
                controller: _descriptionController,
                validator: _required,
                minLines: 3,
                maxLines: 5,
                maxLength: 500,
                decoration: _decoration('Descreva o serviço, público atendido e limites de atuação'),
              ),
              const SizedBox(height: 8),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                value: _acceptTerms,
                controlAffinity: ListTileControlAffinity.leading,
                activeColor: AppTheme.wine,
                onChanged: (value) => setState(() => _acceptTerms = value ?? false),
                title: const Text(
                  'Confirmo que as informações fornecidas deverão ser verdadeiras e que o envio de uma solicitação não garante aprovação nem autorização para prestar serviços pela plataforma.',
                  style: TextStyle(fontSize: 13, height: 1.35),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _submitDemo,
                  icon: const Icon(Icons.fact_check_outlined),
                  label: const Text('Validar formulário demonstrativo'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.wine,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        _notice(),
      ],
    );
  }

  Widget _successView() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 38,
              backgroundColor: AppTheme.blush,
              child: Icon(Icons.check_circle_outline, color: AppTheme.wine, size: 46),
            ),
            const SizedBox(height: 18),
            const Text(
              'Formulário validado!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: AppTheme.wine),
            ),
            const SizedBox(height: 10),
            const Text(
              'Esta foi apenas uma simulação local. Nenhuma solicitação foi enviada, nenhum cadastro foi criado e nenhum prestador foi aprovado.',
              textAlign: TextAlign.center,
              style: TextStyle(height: 1.45, color: Colors.black54),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Voltar à gestão de prestadores'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _fieldLabel(String value) => Padding(
        padding: const EdgeInsets.only(bottom: 7),
        child: Text(value, style: const TextStyle(fontWeight: FontWeight.w700, color: AppTheme.wine)),
      );

  InputDecoration _decoration(String hint) => InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppTheme.antiqueRose),
        ),
      );

  Widget _notice() => Card(
        color: AppTheme.blush,
        child: const Padding(
          padding: EdgeInsets.all(14),
          child: Text(
            'Não informe CPF, documentos pessoais, dados bancários, senhas ou informações de pacientes nesta demonstração. A versão real precisará de aviso de privacidade, base legal, controle de acesso, canal seguro de envio e política de retenção.',
            style: TextStyle(fontSize: 12, height: 1.4, color: AppTheme.wine),
          ),
        ),
      );
}
