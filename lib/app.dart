

import 'package:material_ui/material_ui.dart';

import 'core/theme/app_theme.dart';
import 'screens/portfolio_screen.dart';

class PortfolioApp extends StatefulWidget {
  const PortfolioApp({super.key});

  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  ThemeMode _themeMode = ThemeMode.dark;

  bool get isDark => _themeMode == ThemeMode.dark;

  void _toggleTheme() {
    setState(() {
      _themeMode = isDark
          ? ThemeMode.light
          : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meghna Vaidya | Portfolio',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _themeMode,
      themeAnimationDuration:
          const Duration(milliseconds: 300),
      themeAnimationCurve: Curves.easeInOut,
      home: PortfolioScreen(
        dark: isDark,
        toggleTheme: _toggleTheme,
      ),
    );
  }
}
