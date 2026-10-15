import 'package:flutter/material.dart';
import 'data/progress_box.dart';
import 'features/auth/auth_page.dart';
import 'features/home/home_page.dart';
import 'features/teacher/teacher_dashboard_page.dart';
import 'theme/verse_palette.dart';

Future<void> main() async {
  // Finish setting up Flutter and local storage before showing any screens.
  WidgetsFlutterBinding.ensureInitialized();
  await ProgressBox.init();
  runApp(const ByteQuestApp());
}

class ByteQuestApp extends StatelessWidget {
  const ByteQuestApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Set the shared color scheme and common widget styles for the whole app.
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ByteQuest Zambia',
      theme: ThemeData(
        colorScheme: const ColorScheme.dark(
          primary: VersePalette.red,
          onPrimary: VersePalette.ink,
          secondary: VersePalette.cyan,
          onSecondary: Color(0xFF04131B),
          surface: VersePalette.panel,
          onSurface: VersePalette.ink,
          error: VersePalette.error,
          onError: VersePalette.ink,
        ),
        scaffoldBackgroundColor: VersePalette.midnight,
        appBarTheme: const AppBarTheme(
          backgroundColor: VersePalette.midnight,
          foregroundColor: VersePalette.ink,
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: VersePalette.red,
            foregroundColor: VersePalette.ink,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        useMaterial3: true,
      ),
      home: const AuthGate(),
    );
  }
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    // Listen for login changes so signing in or out switches the root screen appropriately.
    return ValueListenableBuilder<bool>(
      valueListenable: ProgressBox.authListenable,
      builder: (context, _, _) {
        if (!ProgressBox.isAuthenticated) {
          return const AuthPage();
        }
        return ProgressBox.isAdmin
            ? const TeacherDashboardPage()
            : const HomePage();
      },
    );
  }
}
