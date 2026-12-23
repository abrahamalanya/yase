import 'package:material_ui/material_ui.dart';
import '../../../core/theme/app_colors.dart';

class AppPrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;

  const AppPrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: FilledButton(
        onPressed: onPressed,
        child: Text(
                  text,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: AppColors.surface,
                  ),
                ),
      ),
    );
  }
}
