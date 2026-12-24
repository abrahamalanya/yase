import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../domain/entities/home_idea.dart';

class HomeIdeaCard extends StatelessWidget {
  final HomeIdea idea;

  const HomeIdeaCard({super.key, required this.idea});

  @override
  Widget build(BuildContext context) {
    final appearance = _getCategoryAppearance(idea.category);

    final time =
        '${idea.createdAt.hour.toString().padLeft(2, '0')}:'
        '${idea.createdAt.minute.toString().padLeft(2, '0')}';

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
              color: appearance.background,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              appearance.icon,
              color: appearance.foreground,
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
                      time,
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

  _CategoryAppearance _getCategoryAppearance(String category) {
    switch (category.toLowerCase()) {
      case 'producto':
        return const _CategoryAppearance(
          icon: Icons.lightbulb,
          background: Color(0xFFFFE9A8),
          foreground: Color(0xFFE6A900),
        );
      case 'negocio':
        return const _CategoryAppearance(
          icon: Icons.bar_chart,
          background: Color(0xFFDDF1E2),
          foreground: Color(0xFF269B60),
        );
      case 'personal':
        return const _CategoryAppearance(
          icon: Icons.favorite,
          background: Color(0xFFF0E1FA),
          foreground: Color(0xFFAA68D6),
        );
      case 'creatividad':
        return const _CategoryAppearance(
          icon: Icons.rocket_launch,
          background: Color(0xFFFFE8D9),
          foreground: Color(0xFFE97935),
        );
      default:
        return const _CategoryAppearance(
          icon: Icons.lightbulb_outline,
          background: AppColors.primaryLight,
          foreground: AppColors.primary,
        );
    }
  }
}

class _CategoryAppearance {
  final IconData icon;
  final Color background;
  final Color foreground;

  const _CategoryAppearance({
    required this.icon,
    required this.background,
    required this.foreground,
  });
}
