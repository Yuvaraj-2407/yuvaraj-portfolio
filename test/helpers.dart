import 'package:about/app.dart';
import 'package:about/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Screen widths every layout test runs at: phone, tablet, desktop.
const testWidths = <String, double>{
  'mobile': 390,
  'tablet': 800,
  'desktop': 1440,
};

/// Sets the test window size, turns on reduced motion (so there are no
/// looping animations or visibility timers) and disables font downloads.
void prepareView(WidgetTester tester, double width, {double height = 900}) {
  AppTheme.useGoogleFonts = false;
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = 1;
  tester.platformDispatcher.accessibilityFeaturesTestValue =
      const FakeAccessibilityFeatures(disableAnimations: true);
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
}

/// Pumps [child] inside the real app theme, scrollable so tall sections fit.
Future<void> pumpSection(WidgetTester tester, Widget child) async {
  await tester.pumpWidget(
    PortfolioApp(
      home: Scaffold(body: SingleChildScrollView(child: child)),
    ),
  );
  await tester.pump();
}
