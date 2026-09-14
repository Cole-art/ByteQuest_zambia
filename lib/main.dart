import 'package:flutter/material.dart';
import 'data/progress_box.dart';
import 'features/auth/auth_page.dart';
import 'theme/verse_palette.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ProgressBox.init();
  runApp(const ByteQuestApp());
}

class ByteQuestApp extends StatelessWidget {
  const ByteQuestApp({super.key});

  @override
  Widget build(BuildContext context) {
    //this widget is the root of the application, it sets up the theme and home page
    return MaterialApp(
      //removing the debug banner for a cleaner look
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
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
        useMaterial3: true,
      ),
      home: const AuthPage(),
    );
  }
}
