import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'services/favorites_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await favoritesService.load();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Discover Tunisia',
      theme: ThemeData(colorSchemeSeed: Colors.red),
      home: const HomeScreen(),
    );
  }
}