import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const WomanApp());
}

class WomanApp extends StatelessWidget {
  const WomanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WOMAN',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const HomeScreen(),
    );
  }
}
