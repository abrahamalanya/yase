
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController =
      TextEditingController();

  int _selectedIndex = 0;

  final List<_Idea> _ideas = [
    _Idea(
      title: 'App para regar plantas con recordatorios inteligentes',
      description: 'Detectar humedad y avisar solo cuando sea necesario.',
      category: 'Producto',
      time: '10:24',
      icon: Icons.lightbulb,
      color: Color(0xFFFFE9A8),
      iconColor: Color(0xFFE6A900),
      dateGroup: 'Hoy',
    ),
    _Idea(
      title: 'Negocio de desayunos saludables para oficinas',
      description: 'Menú semanal por suscripción, entrega a las 8 am.',
      category: 'Negocio',
      time: '13:17',
      icon: Icons.bar_chart,
      color: Color(0xFFDDF1E2),
      iconColor: Color(0xFF269B60),
      dateGroup: 'Hoy',
    ),
    _Idea(
      title: 'Club de lectura de 15 minutos en el parque',
      description: 'Punto de encuentro los sábados, libros cortos.',
      category: 'Personal',
      time: '19:42',
      icon: Icons.favorite,
      color: Color(0xFFF0E1FA),
      iconColor: Color(0xFFAA68D6),
      dateGroup: 'Hoy',
    ),
    _Idea(
      title: 'Tienda de segunda mano para estudiantes',
      description: 'Compra, vende y cambia libros y apuntes.',
      category: 'Producto',
      time: '18:03',
      icon: Icons.shopping_bag,
      color: Color(0xFFDCEEFF),
      iconColor: Color(0xFF2585C7),
      dateGroup: 'Ayer',
    ),
    _Idea(
      title: 'Reto de dibujar un logo por día',
      description: '30 días para practicar y armar un portafolio.',
      category: 'Creatividad',
      time: '09:15',
      icon: Icons.rocket_launch,
      color: Color(0xFFFFE8D9),
      iconColor: Color(0xFFE97935),
      dateGroup: 'Ayer',
    ),
  ];

  List<_Idea> get _filteredIdeas {
    final query = _searchController.text.toLowerCase().trim();

    if (query.isEmpty) return _ideas;

    return _ideas.where((idea) {
      return idea.title.toLowerCase().contains(query) ||
          idea.description.toLowerCase().contains(query) ||
          idea.category.toLowerCase().contains(query);
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String get _currentDate {
    const months = [
      'enero',
      'febrero',
      'marzo',
      'abril',
      'mayo',
      'junio',
      'julio',
      'agosto',
      'septiembre',
      'octubre',
      'noviembre',
      'diciembre',
    ];

    final now = DateTime.now();

    return '${now.day} de ${months[now.month - 1]}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        _buildHeader(),
                        const SizedBox(height: 22),
                        _buildSummaryCard(),
                        const SizedBox(height: 18),
                        _buildSearch(),
                        const SizedBox(height: 22),
                        _buildIdeasList(),
                      ]),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Próximamente: crear una nueva idea'),
            ),
          );
        },
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.add, size: 30),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.primaryLight,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.lightbulb_outline),
            selectedIcon: Icon(Icons.lightbulb),
            label: 'Ideas',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month),
            label: 'Calendario',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Ajustes',
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hola, Alex 👋',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text(
                '$_currentDate',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: AppColors.primaryLight,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Row(
            children: [
              Icon(
                Icons.cloud_done_outlined,
                size: 16,
                color: AppColors.primary,
              ),
              SizedBox(width: 5),
              Text(
                'Sincronizado',
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        CircleAvatar(
          radius: 18,
          backgroundColor: AppColors.primaryLight,
          child: Text(
            'A',
            style: TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            AppColors.primary,
            AppColors.primaryDark,
          ],
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'HOY  •  $_currentDate',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${_ideas.where((idea) => idea.dateGroup == 'Hoy').length} ideas hoy',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Sigue así, una idea al día suma.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  height: 6,
                  width: 150,
                  decoration: BoxDecoration(
                    color: Colors.white30,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: FractionallySizedBox(
                      widthFactor: 0.65,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.lightbulb_outline,
            size: 65,
            color: Color(0xFFFFD65A),
          ),
        ],
      ),
    );
  }

  Widget _buildSearch() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _searchController,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'Buscar ideas...',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: AppColors.surface,
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        IconButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Próximamente: filtros de ideas'),
              ),
            );
          },
          icon: const Icon(
            Icons.tune,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }

  Widget _buildIdeasList() {
    final ideas = _filteredIdeas;

    if (ideas.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(30),
        child: Center(
          child: Text('No se encontraron ideas.'),
        ),
      );
    }

    final todayIdeas =
        ideas.where((idea) => idea.dateGroup == 'Hoy').toList();

    final yesterdayIdeas =
        ideas.where((idea) => idea.dateGroup == 'Ayer').toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (todayIdeas.isNotEmpty) ...[
          _buildGroupTitle('Hoy', todayIdeas.length),
          const SizedBox(height: 10),
          ...todayIdeas.map(_buildIdeaCard),
          const SizedBox(height: 18),
        ],
        if (yesterdayIdeas.isNotEmpty) ...[
          _buildGroupTitle('Ayer', yesterdayIdeas.length),
          const SizedBox(height: 10),
          ...yesterdayIdeas.map(_buildIdeaCard),
        ],
      ],
    );
  }

  Widget _buildGroupTitle(String title, int count) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        Text(
          '$count ideas',
          style: const TextStyle(
            color: AppColors.primary,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildIdeaCard(_Idea idea) {
    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: idea.color,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              idea.icon,
              color: idea.iconColor,
              size: 23,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  idea.title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  idea.description,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Text(
                        idea.category,
                        style: const TextStyle(
                          fontSize: 10,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    const Spacer(),
                    const Icon(
                      Icons.access_time,
                      size: 12,
                      color: AppColors.textSecondary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      idea.time,
                      style: const TextStyle(
                        fontSize: 10,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(
                      Icons.more_horiz,
                      size: 18,
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Idea {
  final String title;
  final String description;
  final String category;
  final String time;
  final IconData icon;
  final Color color;
  final Color iconColor;
  final String dateGroup;

  const _Idea({
    required this.title,
    required this.description,
    required this.category,
    required this.time,
    required this.icon,
    required this.color,
    required this.iconColor,
    required this.dateGroup,
  });
}
