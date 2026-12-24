import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';

class HomeCreateIdeaButton extends StatelessWidget {
  final VoidCallback onPressed;

  const HomeCreateIdeaButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: onPressed,
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Icon(Icons.add, size: 30),
    );
  }
}
