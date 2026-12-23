import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/app_primary_button.dart';

class WelcomePage extends StatelessWidget {
  final VoidCallback onCompleted;

  const WelcomePage({super.key, required this.onCompleted});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.lightbulb,
                  size: 100,
                  color: AppColors.accent,
                ),
                const SizedBox(height: 24),
                const Text(
                  'Una idea al día',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Tus ideas, todos los días.\nIncluso sin internet.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 17, color: AppColors.textPrimary),
                ),
                const SizedBox(height: 50),
                AppPrimaryButton(
                  text: 'Comenzar',
                  onPressed: onCompleted,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
