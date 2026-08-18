import 'package:flutter/material.dart';
import '../features/home/home_screen.dart';
import 'theme.dart';

class NeonRushApp extends StatelessWidget {
  const NeonRushApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Neon Rush',
      theme: AppTheme.neonTheme,
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}
