import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../domain/entities/home_idea.dart';

import 'widgets/home_header.dart';
import 'widgets/home_summary_card.dart';
import 'widgets/home_search_bar.dart';
import 'widgets/home_idea_list.dart';
import 'widgets/home_bottom_navigation.dart';
import 'widgets/home_create_idea_button.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController = TextEditingController();

  int _selectedIndex = 0;

  final List<HomeIdea> _ideas = [
    HomeIdea(
      title: 'App para regar plantas con recordatorios inteligentes',
      description: 'Detectar humedad y avisar solo cuando sea necesario.',
      category: 'Producto',
      createdAt: DateTime.now().subtract(const Duration(hours: 1)),
    ),
    HomeIdea(
      title: 'Negocio de desayunos saludables para oficinas',
      description: 'Menú semanal por suscripción, entrega a las 8 am.',
      category: 'Negocio',
      createdAt: DateTime.now().subtract(const Duration(hours: 4)),
    ),
    HomeIdea(
      title: 'Club de lectura de 15 minutos en el parque',
      description: 'Punto de encuentro los sábados, libros cortos.',
      category: 'Personal',
      createdAt: DateTime.now().subtract(const Duration(hours: 8)),
    ),
    HomeIdea(
      title: 'Tienda de segunda mano para estudiantes',
      description: 'Compra, vende y cambia libros y apuntes.',
      category: 'Producto',
      createdAt: DateTime.now().subtract(const Duration(days: 1, hours: 2)),
    ),
    HomeIdea(
      title: 'Reto de dibujar un logo por día',
      description: '30 días para practicar y armar un portafolio.',
      category: 'Creatividad',
      createdAt: DateTime.now().subtract(const Duration(days: 1, hours: 5)),
    ),
  ];

  List<HomeIdea> get _filteredIdeas {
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
                        HomeHeader(
                          userName: 'Abraham',
                          currentDate: _currentDate,
                        ),
                        const SizedBox(height: 22),
                        HomeSummaryCard(
                          ideasCount: _ideas.where((idea) {
                            final now = DateTime.now();

                            return idea.createdAt.year == now.year &&
                                idea.createdAt.month == now.month &&
                                idea.createdAt.day == now.day;
                          }).length,
                          progress: 0.95,
                          currentDate: _currentDate,
                        ),
                        const SizedBox(height: 18),
                        HomeSearchBar(
                          controller: _searchController,
                          onChanged: (_) => setState(() {}),
                          onFilterPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Próximamente: filtros de ideas'),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 22),
                        HomeIdeaList(ideas: _filteredIdeas),
                      ]),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: HomeCreateIdeaButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Próximamente: crear una nueva idea'),
            ),
          );
        },
      ),
      bottomNavigationBar: HomeBottomNavigation(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
