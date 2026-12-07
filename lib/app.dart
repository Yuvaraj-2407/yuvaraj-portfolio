import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'data/portfolio_data.dart';
import 'features/portfolio/portfolio_page.dart';

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key, this.home = const PortfolioPage()});

  /// Replaceable in tests.
  final Widget home;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '${PortfolioData.name} · ${PortfolioData.role}',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppTheme.background,
        colorScheme: const ColorScheme.dark(
          primary: AppTheme.primary,
          secondary: AppTheme.secondary,
          surface: AppTheme.surface,
        ),
        splashFactory: NoSplash.splashFactory,
        highlightColor: Colors.transparent,
        useMaterial3: true,
      ),
      home: home,
    );
  }
}
