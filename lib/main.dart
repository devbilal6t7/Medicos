import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'features/splash/presentation/screens/splash_screen.dart';
import 'providers/navigation_provider.dart';

void main() {
  runApp(const MedicosApp());
}

class MedicosApp extends StatelessWidget {
  const MedicosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => NavigationProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'MDCAT Preparation',
        theme: _buildTheme(Brightness.light),
        darkTheme: _buildTheme(Brightness.dark),
        home: const SplashScreen(),
      ),
    );
  }

  ThemeData _buildTheme(Brightness brightness) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF2479FF),
      brightness: brightness,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: brightness == Brightness.dark
          ? const Color(0xFF10131A)
          : const Color(0xFFF7F9FD),
      fontFamily: 'Lato',
    );
  }
}
