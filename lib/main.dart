import 'package:material_ui/material_ui.dart';

import 'core/onboarding/onboarding_storage.dart';
import 'core/theme/app_theme.dart';

import 'features/onboarding/presentation/welcome_page.dart';
import 'features/home/presentation/home_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const YaseApp());
}

class YaseApp extends StatelessWidget {
  const YaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ya sé',
      theme: AppTheme.lightTheme,
      home: const InitialPage(),
    );
  }
}

class InitialPage extends StatefulWidget {
  const InitialPage({super.key});

  @override
  State<InitialPage> createState() => _InitialPageState();
}

class _InitialPageState extends State<InitialPage> {
  late Future<bool> _onboardingStatus;

  @override
  void initState() {
    super.initState();
    _onboardingStatus = OnboardingStorage.isCompleted();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _onboardingStatus,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasError) {
          return const Scaffold(
            body: Center(child: Text('Error al iniciar la aplicación')),
          );
        }

        // MODO PRODUCCIÓN: Mostrar una vez la presentación
        /*
        if (snapshot.data == true) {
          return const HomePage();
        }
        */

        return WelcomePage(
          onCompleted: () async {
            final navigator = Navigator.of(context);

            await OnboardingStorage.complete();

            if (!mounted) return;

            navigator.pushReplacement(
              MaterialPageRoute(builder: (_) => const HomePage()),
            );
          },
        );
      },
    );
  }
}
