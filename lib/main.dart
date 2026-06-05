import 'package:flutter/material.dart';
import 'core/database_factory.dart';
import 'features/welcome/role_selection_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDatabaseFactory();
  runApp(const GakuApp());
}

class GakuApp extends StatelessWidget {
  const GakuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GakumonHub',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: Colors.white,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const RoleSelectionPage(),
      },
    );
  }
}
