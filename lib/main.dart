import 'package:flutter/material.dart';
import 'config/colors.dart';
import 'screens/welcome/bienvenida_page.dart';

void main() {
  runApp(const MundoPlanoApp());
}

class MundoPlanoApp extends StatelessWidget {
  const MundoPlanoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mundo Plano',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.bg,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.accent,
          secondary: AppColors.magenta,
          surface: AppColors.bg2,
        ),
        useMaterial3: true,
        fontFamily: 'BalooTammudu2',
        textTheme: const TextTheme(
          // Títulos grandes → Fredoka SemiBold
          displayLarge: TextStyle(fontFamily: 'Fredoka', fontWeight: FontWeight.w600),
          displayMedium: TextStyle(fontFamily: 'Fredoka', fontWeight: FontWeight.w600),
          displaySmall: TextStyle(fontFamily: 'Fredoka', fontWeight: FontWeight.w600),
          headlineLarge: TextStyle(fontFamily: 'Fredoka', fontWeight: FontWeight.w600),
          headlineMedium: TextStyle(fontFamily: 'Fredoka', fontWeight: FontWeight.w600),
          headlineSmall: TextStyle(fontFamily: 'Fredoka', fontWeight: FontWeight.w600),
          titleLarge: TextStyle(fontFamily: 'Fredoka', fontWeight: FontWeight.w600),
          titleMedium: TextStyle(fontFamily: 'Fredoka', fontWeight: FontWeight.w600),
          titleSmall: TextStyle(fontFamily: 'Fredoka', fontWeight: FontWeight.w600),
          // Textos pequeños → BalooTammudu2 Medium
          bodyLarge: TextStyle(fontFamily: 'BalooTammudu2', fontWeight: FontWeight.w500),
          bodyMedium: TextStyle(fontFamily: 'BalooTammudu2', fontWeight: FontWeight.w500),
          bodySmall: TextStyle(fontFamily: 'BalooTammudu2', fontWeight: FontWeight.w500),
          labelLarge: TextStyle(fontFamily: 'BalooTammudu2', fontWeight: FontWeight.w500),
          labelMedium: TextStyle(fontFamily: 'BalooTammudu2', fontWeight: FontWeight.w500),
          labelSmall: TextStyle(fontFamily: 'BalooTammudu2', fontWeight: FontWeight.w500),
        ),
      ),
      home: const BienvenidaPage(),
    );
  }
}