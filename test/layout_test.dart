import 'package:about/app.dart';
import 'package:about/core/theme/layout.dart';
import 'package:about/data/portfolio_data.dart';
import 'package:about/features/portfolio/portfolio_controller.dart';
import 'package:about/features/portfolio/sections/about_section.dart';
import 'package:about/features/portfolio/sections/contact_section.dart';
import 'package:about/features/portfolio/sections/experience_section.dart';
import 'package:about/features/portfolio/sections/hero_section.dart';
import 'package:about/features/portfolio/sections/projects_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

void main() {
  for (final MapEntry(key: name, value: width) in testWidths.entries) {
    group('$name (${width.toInt()}px)', () {
      final pad = LayoutBreakpoints.pagePadding(width);

      testWidgets('full page renders without errors', (tester) async {
        prepareView(tester, width);
        await tester.pumpWidget(const PortfolioApp());
        await tester.pump();

        expect(find.text(PortfolioData.name), findsOneWidget);
        expect(find.text(PortfolioData.availability), findsOneWidget);
        expect(tester.takeException(), isNull);
      });

      testWidgets('hero has resume and project actions', (tester) async {
        prepareView(tester, width);
        await pumpSection(
          tester,
          HeroSection(width: width, padding: pad, onProjects: () {}),
        );

        expect(find.text('Download resume'), findsOneWidget);
        expect(find.text('View projects'), findsOneWidget);
        for (final link in PortfolioData.socialLinks) {
          expect(find.byTooltip(link.name), findsOneWidget);
        }
        expect(tester.takeException(), isNull);
      });

      testWidgets('about section fits', (tester) async {
        prepareView(tester, width);
        await pumpSection(tester, AboutSection(padding: pad, width: width));

        expect(find.text('About'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });

      testWidgets('projects section fits and filters', (tester) async {
        prepareView(tester, width);
        final controller = PortfolioController();
        addTearDown(controller.dispose);

        await pumpSection(
          tester,
          ListenableBuilder(
            listenable: controller,
            builder: (_, _) => ProjectsSection(
              padding: pad,
              width: width,
              filters: controller.filters,
              selectedFilter: controller.filter,
              projects: controller.visibleProjects,
              onFilterChanged: controller.selectFilter,
            ),
          ),
        );
        expect(find.text('SkyPeople'), findsOneWidget);

        await tester.tap(find.widgetWithText(FilterChip, 'Personal'));
        await tester.pump();

        expect(find.text('SkyPeople'), findsNothing);
        expect(find.text('SpendRivo'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });

      testWidgets('experience section fits', (tester) async {
        prepareView(tester, width);
        await pumpSection(tester, ExperienceSection(padding: pad, width: width));

        expect(
          find.text(PortfolioData.experiences.first.company),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
      });

      testWidgets('contact section fits', (tester) async {
        prepareView(tester, width);
        await pumpSection(tester, ContactSection(padding: pad, width: width));

        expect(find.text(PortfolioData.email), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    });
  }

  testWidgets('tapping a project opens its case study', (tester) async {
    prepareView(tester, 1440);
    await pumpSection(
      tester,
      ProjectsSection(
        padding: LayoutBreakpoints.pagePadding(1440),
        width: 1440,
        filters: const ['All'],
        selectedFilter: 'All',
        projects: PortfolioData.projects,
        onFilterChanged: (_) {},
      ),
    );

    await tester.tap(find.text('SkyPeople'));
    await tester.pumpAndSettle();

    expect(find.text('THE HARD PART'), findsOneWidget);
    expect(find.byTooltip('Close'), findsOneWidget);

    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(find.text('THE HARD PART'), findsNothing);
  });
}
