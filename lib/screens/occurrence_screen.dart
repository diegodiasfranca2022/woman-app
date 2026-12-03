import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class OccurrenceScreen extends StatefulWidget {
  const OccurrenceScreen({super.key});

  @override
  State<OccurrenceScreen> createState() => _OccurrenceScreenState();
}

class _OccurrenceScreenState extends State<OccurrenceScreen> {
  String? selectedLevel;

  static const levels = [
    _Level(
      name: 'Emergência imediata',
      color: Color(0xFFB3261E),
      description: 'Há perigo acontecendo agora ou risco imediato à integridade física.',
      guidance: 'Em uma emergência real, procure imediatamente os serviços oficiais de emergência. Esta tela ainda é apenas demonstrativa.',
    ),
    _Level(
      name: 'Ameaça ou risco elevado',
      color: Color(0xFFE36B32),
      description: 'Existe ameaça, perseguição ou situação que pode se agravar.',
      guidance: 'Busque um local seguro, se possível, e procure orientação dos canais oficiais.',
    ),
    _Level(
      name: 'Preocupação ou risco preventivo',
      color: Color(0xFFE0B33D),
      description: 'Você percebe sinais de risco e deseja orientação ou apoio preventivo.',
      guidance: 'Registre informações com segurança e procure uma rede de apoio confiável.',
    ),
    _Level(
      name: 'Orientação e informação',
      color: Color(0xFF557DA8),
      description: 'Você deseja conhecer recursos, direitos e serviços de apoio.',
      guidance: 'Consulte informações de fontes oficiais e serviços reconhecidos.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final matches = levels.where((level) => level.name == selectedLevel);
    final selected = matches.isEmpty ? null : matches.first;
    return Scaffold(
      appBar: AppBar(title: const Text('Classificação da situação')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Como podemos classificar o que está acontecendo?',
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800, color: AppTheme.wine),
            ),
            const SizedBox(height: 8),
            const Text(
              'Escolha a opção que melhor representa a situação. Esta etapa serve para demonstrar o fluxo do aplicativo.',
              style: TextStyle(color: Colors.black54, height: 1.4),
            ),
            const SizedBox(height: 20),
            for (final level in levels) _levelCard(level),
            if (selected != null) ...[
              const SizedBox(height: 16),
              Card(
                color: AppTheme.blush,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(selected.name, style: const TextStyle(fontWeight: FontWeight.w800, color: AppTheme.wine)),
                      const SizedBox(height: 8),
                      Text(selected.guidance),
                    ],
                  ),
                ),
              ),
            ],
            const SizedBox(height: 16),
            const Text(
              'Importante: o WOMAN ainda não envia alertas, não compartilha localização e não aciona serviços. Não dependa desta demonstração para pedir ajuda em uma emergência.',
              style: TextStyle(fontSize: 12, color: Colors.black54, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }

  Widget _levelCard(_Level level) {
    final isSelected = selectedLevel == level.name;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: isSelected ? level.color : Colors.transparent, width: 2),
      ),
      child: ListTile(
        onTap: () => setState(() => selectedLevel = level.name),
        leading: CircleAvatar(backgroundColor: level.color, radius: 13),
        title: Text(level.name, style: const TextStyle(fontWeight: FontWeight.w700, color: AppTheme.wine)),
        subtitle: Text(level.description),
        trailing: Icon(isSelected ? Icons.check_circle : Icons.chevron_right, color: level.color),
      ),
    );
  }
}

class _Level {
  final String name;
  final Color color;
  final String description;
  final String guidance;

  const _Level({
    required this.name,
    required this.color,
    required this.description,
    required this.guidance,
  });
}
