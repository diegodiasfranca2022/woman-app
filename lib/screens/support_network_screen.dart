import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SupportNetworkScreen extends StatelessWidget {
  const SupportNetworkScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rede de apoio')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Você não precisa buscar ajuda sozinha.',
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800, color: AppTheme.wine),
            ),
            const SizedBox(height: 8),
            const Text(
              'Conheça canais públicos de atendimento. Em uma emergência, use diretamente o número adequado; o WOMAN ainda não faz o acionamento por você.',
              style: TextStyle(color: Colors.black54, height: 1.4),
            ),
            const SizedBox(height: 20),
            _serviceCard(
              context,
              icon: Icons.local_police_outlined,
              title: 'Polícia Militar — 190',
              description: 'Para perigo imediato, ameaça em andamento ou necessidade de intervenção policial.',
              tag: 'Emergência',
            ),
            _serviceCard(
              context,
              icon: Icons.support_agent_outlined,
              title: 'Central de Atendimento à Mulher — 180',
              description: 'Orientação sobre direitos, informações sobre serviços da rede e registro de denúncias. Gratuito, 24 horas.',
              tag: 'Gratuito • 24 horas',
              extra: 'WhatsApp oficial: (61) 9610-0180',
            ),
            _serviceCard(
              context,
              icon: Icons.local_hospital_outlined,
              title: 'SAMU — 192',
              description: 'Atendimento móvel em urgências e emergências de saúde.',
              tag: 'Emergência de saúde',
            ),
            _serviceCard(
              context,
              icon: Icons.fire_truck_outlined,
              title: 'Corpo de Bombeiros — 193',
              description: 'Incêndios, salvamentos, resgates e outras ocorrências atendidas pelos bombeiros.',
              tag: 'Emergência',
            ),
            _serviceCard(
              context,
              icon: Icons.record_voice_over_outlined,
              title: 'Disque Direitos Humanos — 100',
              description: 'Recebe denúncias de violações de direitos humanos, inclusive contra crianças e adolescentes.',
              tag: 'Gratuito • 24 horas',
            ),
            const SizedBox(height: 18),
            const Text('Serviços particulares e Premium', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.wine)),
            const SizedBox(height: 8),
            Card(
              color: AppTheme.blush,
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Área em planejamento', style: TextStyle(fontWeight: FontWeight.w800, color: AppTheme.wine)),
                    SizedBox(height: 6),
                    Text('Futuramente, o WOMAN poderá apresentar prestadores independentes verificados, com preços, condições e eventual comissão informados com transparência. Nenhum parceiro está sendo anunciado ou recomendado nesta versão.'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Os canais e suas atribuições devem ser conferidos periodicamente em fontes oficiais. O WOMAN não substitui serviços públicos de emergência.',
              style: TextStyle(fontSize: 12, color: Colors.black54, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }

  Widget _serviceCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
    required String tag,
    String? extra,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: AppTheme.blush,
              foregroundColor: AppTheme.wine,
              child: Icon(icon),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.w800, color: AppTheme.wine)),
                  const SizedBox(height: 5),
                  Text(description, style: const TextStyle(height: 1.35)),
                  if (extra != null) ...[
                    const SizedBox(height: 6),
                    Text(extra, style: const TextStyle(fontWeight: FontWeight.w600)),
                  ],
                  const SizedBox(height: 8),
                  Text(tag, style: const TextStyle(color: AppTheme.antiqueRose, fontWeight: FontWeight.w700, fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
