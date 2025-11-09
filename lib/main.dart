import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const BloomWalletApp());
}

class BloomWalletApp extends StatelessWidget {
  const BloomWalletApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bloom Wallet',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFFE8DFF5), // lavender pastel
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFFF8F9),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.black87,
          elevation: 0,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
