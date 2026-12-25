import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const AyatiApp());
}

class AyatiApp extends StatelessWidget {
  const AyatiApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'آياتي',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: const Color(0xFF0B1714),
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFC9A45C), brightness: Brightness.dark, surface: const Color(0xFF14231F)),
      appBarTheme: const AppBarTheme(backgroundColor: Color(0xFF0B1714), foregroundColor: Colors.white),
      inputDecorationTheme: InputDecorationTheme(
        filled: true, fillColor: const Color(0xFF1A2A25),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Color(0xFF294139))),
      ),
    ),
    home: const HomeScreen(),
  );
}