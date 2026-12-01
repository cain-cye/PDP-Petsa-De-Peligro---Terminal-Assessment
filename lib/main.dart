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
          seedColor: const Color(0xFFB71C1C), // Alert crimson for "Petsa De Peligro" theme
          secondary: const Color(0xFFFFB300), // Warm amber accent
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFB71C1C),
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
      ),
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

