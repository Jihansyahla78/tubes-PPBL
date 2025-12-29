import 'package:flutter/material.dart';
import 'features/welcome/role_selection_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GakumonHub Integrated',
      theme: ThemeData(
        // Copy the ThemeData from your original code here
        primaryColor: const Color(0xFF102A43),
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0097A7),
          primary: const Color(0xFF102A43),
          secondary: const Color(0xFF0097A7),
        ),
      ),
      home: const RoleSelectionPage(),
    );
  }
}