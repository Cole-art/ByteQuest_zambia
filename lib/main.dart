import 'package:flutter/material.dart';
import 'features/home/home_page.dart';

void main() {
  //entry point of the app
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
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}