import 'package:material_ui/material_ui.dart';

import '../../domain/entities/home_idea.dart';
import 'home_idea_card.dart';

class HomeIdeaList extends StatelessWidget {
  final List<HomeIdea> ideas;
  final ValueChanged<HomeIdea> onIdeaTap;

  const HomeIdeaList({super.key, required this.ideas, required this.onIdeaTap});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));

    final todayIdeas = ideas.where((idea) {
      return _isSameDay(idea.createdAt, today);
    }).toList();

    final yesterdayIdeas = ideas.where((idea) {
      return _isSameDay(idea.createdAt, yesterday);
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (todayIdeas.isNotEmpty) ...[
          _buildGroupTitle(context, 'Hoy', todayIdeas.length),
          const SizedBox(height: 10),
          ...todayIdeas.map((idea) => _buildCard(idea)),
          const SizedBox(height: 18),
        ],
        if (yesterdayIdeas.isNotEmpty) ...[
          _buildGroupTitle(context, 'Ayer', yesterdayIdeas.length),
          const SizedBox(height: 10),
          ...yesterdayIdeas.map((idea) => _buildCard(idea)),
        ],
        if (ideas.isEmpty)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text('No se encontraron ideas.'),
            ),
          ),
      ],
    );
  }

  bool _isSameDay(DateTime date, DateTime comparison) {
    return date.year == comparison.year &&
        date.month == comparison.month &&
        date.day == comparison.day;
  }

  Widget _buildGroupTitle(BuildContext context, String title, int count) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        Text('$count ideas'),
      ],
    );
  }

  Widget _buildCard(HomeIdea idea) {
    return InkWell(
      onTap: () => onIdeaTap(idea),
      borderRadius: BorderRadius.circular(14),
      child: HomeIdeaCard(idea: idea),
    );
  }
}
