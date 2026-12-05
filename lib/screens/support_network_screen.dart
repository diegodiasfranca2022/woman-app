import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';

enum _ServiceType { emergency, guidance, health, rights }

class _SupportService {
  const _SupportService({
    required this.title,
    required this.number,
    required this.description,
    required this.type,
    required this.icon,
    required this.availability,
  });

  final String title;
  final String number;
  final String description;
  final _ServiceType type;
  final IconData icon;
  final String availability;
}

class SupportNetworkScreen extends StatefulWidget {
  const SupportNetworkScreen({super.key});

  @override
  State<SupportNetworkScreen> createState() => _SupportNetworkScreenState();
}

class _SupportNetworkScreenState extends State<SupportNetworkScreen> {
  final TextEditingController _searchController = TextEditingController();
  _ServiceType? _selectedType;

  static const List<_SupportService> _services = [
    _SupportService(
      title: 'Polícia Militar',
      number: '190',
      description: 'Para situações de perigo imediato que exigem atendimento policial.',
      type: _ServiceType.emergency,
      icon: Icons.local_police_outlined,
      availability: 'Emergência',
    ),
    _SupportService(
      title: 'Central de Atendimento à Mulher',
      number: '180',
      description: 'Orientação, informações sobre direitos e serviços da rede de atendimento à mulher.',
      type: _ServiceType.guidance,
      icon: Icons.support_agent_outlined,
      availability: 'Gratuito • 24 horas',
    ),
    _SupportService(
      title: 'SAMU',
      number: '192',
      description: 'Atendimento móvel em urgências e emergências de saúde.',
      type: _ServiceType.health,
      icon: Icons.local_hospital_outlined,
      availability: 'Emergência de saúde',
    ),
    _SupportService(
      title: 'Corpo de Bombeiros',
      number: '193',
      description: 'Incêndios, salvamentos, resgates e outras ocorrências atendidas pelos bombeiros.',
      type: _ServiceType.emergency,
      icon: Icons.fire_truck_outlined,
      availability: 'Emergência',
    ),
    _SupportService(
      title: 'Disque Direitos Humanos',
      number: '100',
      description: 'Canal para denúncias de violações de direitos humanos.',
      type: _ServiceType.rights,
      icon: Icons.record_voice_over_outlined,
      availability: 'Gratuito • 24 horas',
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<_SupportService> get _filteredServices {
    final query = _searchController.text.trim().toLowerCase();
    return _services.where((service) {
      final matchesType = _selectedType == null || service.type == _selectedType;
      final matchesQuery = query.isEmpty ||
          service.title.toLowerCase().contains(query) ||
          service.number.contains(query) ||
          service.description.toLowerCase().contains(query);
      return matchesType && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final services = _filteredServices;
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
              'Consulte canais públicos de atendimento. Se houver perigo imediato, procure diretamente o serviço de emergência adequado.',
              style: TextStyle(color: Colors.black54, height: 1.4),
            ),
            const SizedBox(height: 18),
            TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Buscar serviço ou número',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Limpar busca',
                        onPressed: () {
                          _searchController.clear();
                          setState(() {});
                        },
                        icon: const Icon(Icons.close),
                      ),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _filterChip('Todos', null),
                _filterChip('Emergência', _ServiceType.emergency),
                _filterChip('Orientação', _ServiceType.guidance),
                _filterChip('Saúde', _ServiceType.health),
                _filterChip('Direitos', _ServiceType.rights),
              ],
            ),
            const SizedBox(height: 18),
            if (services.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 28),
                child: Center(child: Text('Nenhum serviço encontrado. Tente outra busca.')),
              )
            else
              ...services.map(_serviceCard),
            const SizedBox(height: 14),
            const Text(
              'Para copiar um número, toque em “Copiar número”. A ligação deve ser feita por você no aplicativo de telefone do aparelho.',
              style: TextStyle(fontSize: 12, color: Colors.black54, height: 1.4),
            ),
            const SizedBox(height: 18),
            const Text(
              'Serviços particulares e Premium',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.wine),
            ),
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
                    Text('Futuramente, o WOMAN poderá apresentar prestadores independentes após verificação documental e contratual. Preços, condições, limites do serviço e eventual remuneração da plataforma deverão ser exibidos antes da contratação.'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'Importante: esta versão é demonstrativa. O WOMAN não envia alertas, não realiza ligações e não aciona órgãos públicos automaticamente. Os canais e suas atribuições devem ser conferidos periodicamente em fontes oficiais.',
              style: TextStyle(fontSize: 12, color: Colors.black54, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }

  Widget _filterChip(String label, _ServiceType? type) {
    final selected = _selectedType == type;
    return FilterChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => setState(() => _selectedType = type),
      selectedColor: AppTheme.blush,
      checkmarkColor: AppTheme.wine,
      labelStyle: TextStyle(
        color: selected ? AppTheme.wine : Colors.black87,
        fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
      ),
      side: BorderSide(color: selected ? AppTheme.antiqueRose : Colors.black12),
    );
  }

  Widget _serviceCard(_SupportService service) {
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
              child: Icon(service.icon),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(service.title, style: const TextStyle(fontWeight: FontWeight.w800, color: AppTheme.wine)),
                  const SizedBox(height: 4),
                  Text(
                    service.number,
                    style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w900, color: AppTheme.wine),
                  ),
                  const SizedBox(height: 5),
                  Text(service.description, style: const TextStyle(height: 1.35)),
                  const SizedBox(height: 7),
                  Text(
                    service.availability,
                    style: const TextStyle(color: AppTheme.antiqueRose, fontWeight: FontWeight.w700, fontSize: 12),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      onPressed: () async {
                        await Clipboard.setData(ClipboardData(text: service.number));
                        if (!mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Número ${service.number} copiado.')),
                        );
                      },
                      icon: const Icon(Icons.copy, size: 16),
                      label: const Text('Copiar número'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
