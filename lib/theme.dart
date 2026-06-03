import 'package:flutter/material.dart';
import 'features/welcome/role_selection_page.dart';

void main() {
  runApp(const GakuApp());
}

class GakuApp extends StatelessWidget {
  const GakuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gaku',
      home: const RoleSelectionPage(),
    );
  }
}