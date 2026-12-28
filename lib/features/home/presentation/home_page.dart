import 'package:material_ui/material_ui.dart';

import '../../../core/database/database_instance.dart';
import '../../../core/theme/app_colors.dart';
import '../domain/entities/home_idea.dart';

import 'widgets/home_header.dart';
import 'widgets/home_summary_card.dart';
import 'widgets/home_search_bar.dart';
import 'widgets/home_idea_list.dart';
import 'widgets/home_bottom_navigation.dart';
import 'widgets/home_create_idea_button.dart';

import '../../ideas/presentation/pages/create_idea_page.dart';
import '../../ideas/presentation/pages/idea_detail_page.dart';
import '../../ideas/data/repositories/idea_repository.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController = TextEditingController();

  int _selectedIndex = 0;

  final _ideaRepository = IdeaRepository(appDatabase);

  List<HomeIdea> _ideas = [];

  bool _isLoading = true;
  String? _loadError;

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
  void initState() {
    super.initState();
    _loadIdeas();
  }

  Future<void> _loadIdeas() async {
    try {
      final records = await _ideaRepository.getIdeas();

      final ideas = records.map((record) {
        final content = record.content;
        final customTitle = record.title?.trim() ?? '';

        final displayTitle = customTitle.isNotEmpty
            ? customTitle
            : content.length <= 60
            ? content
            : '${content.substring(0, 60).trimRight()}...';

        return HomeIdea(
          id: record.id,
          title: displayTitle,
          description: content,
          category: record.category,
          createdAt: record.createdAt,
        );
      }).toList();

      if (!mounted) return;

      setState(() {
        _ideas = ideas;
        _isLoading = false;
        _loadError = null;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
        _loadError = e.toString();
      });
    }
  }

  Future<void> _openCreateIdea() async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const CreateIdeaPage()),
    );

    if (!mounted) return;

    if (result == true) {
      await _loadIdeas();
    }
  }

  Future<void> _openIdeaDetail(HomeIdea idea) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => IdeaDetailPage(ideaId: idea.id)),
    );

    if (!mounted) return;

    if (result == true) {
      await _loadIdeas();
    }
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
                        if (_isLoading)
                          const Center(
                            child: Padding(
                              padding: EdgeInsets.all(30),
                              child: CircularProgressIndicator(),
                            ),
                          )
                        else if (_loadError != null)
                          Center(
                            child: Column(
                              children: [
                                const Text('No se pudieron cargar tus ideas.'),
                                TextButton(
                                  onPressed: _loadIdeas,
                                  child: const Text('Reintentar'),
                                ),
                              ],
                            ),
                          )
                        else if (_filteredIdeas.isEmpty)
                          const Center(
                            child: Padding(
                              padding: EdgeInsets.all(24),
                              child: Text(
                                'Todavía no tienes ideas registradas.',
                              ),
                            ),
                          )
                        else
                          HomeIdeaList(
                            ideas: _filteredIdeas,
                            onIdeaTap: _openIdeaDetail,
                          ),
                      ]),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: HomeCreateIdeaButton(onPressed: _openCreateIdea),
      bottomNavigationBar: HomeBottomNavigation(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          if (index == 1) {
            _openCreateIdea();
            return;
          }

          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
