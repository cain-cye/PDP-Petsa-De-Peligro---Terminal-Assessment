import 'package:flutter/material.dart';
import 'screens/home_dashboard_screen.dart';
import 'screens/add_entry_screen.dart';
import 'screens/entry_detail_screen.dart';

void main() {
  // Week 13: Entry point of the Flutter application, launching the root widget.
  runApp(const PetsaDePeligroApp());
}

/// Week 13 & 17: Root StatelessWidget configuring app-wide ThemeData and Named Routes.
class PetsaDePeligroApp extends StatelessWidget {
  const PetsaDePeligroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PDP: Petsa De Peligro',
      debugShowCheckedModeBanner: false,
      // Week 14 & 17: Global ThemeData ensures consistent colors, typography, and button styles
      // across every screen without repeating styling code.
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0F172A), // Deep Midnight Slate
          secondary: const Color(0xFF10B981), // Fresh Emerald
          surface: const Color(0xFFF8FAFC),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0F172A),
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF0F172A),
          foregroundColor: Colors.white,
        ),
      ), // ThemeData
      
      // Week 15: Named Routes map string paths to separate screen files for structured navigation.
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeDashboardScreen(),
        '/add-entry': (context) => const AddEntryScreen(),
        '/detail': (context) => const EntryDetailScreen(),
      },
    );
  }
}

