import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/layout.dart';
import '../../../core/utils/motion.dart';
import '../../../models/models.dart';
import '../../../shared/widgets/reveal.dart';
import '../widgets/featured_project_card.dart';
import '../widgets/project_card.dart';
import '../widgets/responsive_wrap.dart';
import '../widgets/section_header.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({
    super.key,
    required this.padding,
    required this.width,
    required this.filters,
    required this.selectedFilter,
    required this.projects,
    required this.onFilterChanged,
  });

  final EdgeInsets padding;
  final double width;
  final List<String> filters;
  final String selectedFilter;
  final List<Project> projects;
  final ValueChanged<String> onFilterChanged;

  @override
  Widget build(BuildContext context) {
    final contentW = LayoutBreakpoints.contentWidth(width, padding);
    final featured = [
      for (final p in projects)
        if (p.caseStudy != null) p,
    ];
    final rest = [
      for (final p in projects)
        if (p.caseStudy == null) p,
    ];
    final featuredCols = LayoutBreakpoints.isCompact(width) ? 1 : 2;
    final featuredW = (contentW - 20 * (featuredCols - 1)) / featuredCols;

    final grid = Column(
      key: ValueKey(selectedFilter),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (featured.isNotEmpty)
          Wrap(
            spacing: 20,
            runSpacing: 20,
            children: [
              for (final (i, p) in featured.indexed)
                SizedBox(
                  width: featuredW,
                  child: Reveal(
                    delayMs: 60 + (i % featuredCols) * 120,
                    slideY: 0.1,
                    child: FeaturedProjectCard(
                      project: p,
                      index: i,
                      accent: AppTheme.accents[i % AppTheme.accents.length],
                    ),
                  ),
                ),
            ],
          ),
        if (featured.isNotEmpty && rest.isNotEmpty) ...[
          const SizedBox(height: 44),
          Text(
            'MORE THINGS I HAVE BUILT',
            style: AppTheme.mono(
              const TextStyle(
                fontSize: 13,
                letterSpacing: 2.5,
                color: AppTheme.textMuted,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 18),
        ],
        ResponsiveWrap(
          width: contentW,
          children: [
            for (final (i, p) in rest.indexed)
              Reveal(
                delayMs: 50 + (i % 3) * 70,
                slideY: 0.08,
                child: ProjectCard(project: p),
              ),
          ],
        ),
      ],
    );

    return Padding(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Reveal(
            child: SectionHeader(
              eyebrow: '02',
              title: 'Projects',
              subtitle:
                  'Production apps I built, with case studies for the '
                  'main ones. Tap a card to read more.',
            ),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final f in filters)
                FilterChip(
                  label: Text(f),
                  selected: f == selectedFilter,
                  onSelected: (_) => onFilterChanged(f),
                  showCheckmark: false,
                  labelStyle: AppTheme.label.copyWith(
                    color: f == selectedFilter
                        ? AppTheme.background
                        : AppTheme.textSecondary,
                  ),
                  selectedColor: AppTheme.accent,
                  backgroundColor: AppTheme.surface,
                  side: BorderSide(
                    color: f == selectedFilter
                        ? AppTheme.accent
                        : AppTheme.border,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 8,
                  ),
                  shape: const StadiumBorder(),
                ),
            ],
          ),
          const SizedBox(height: 32),
          if (reduceMotion(context))
            grid
          else
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              layoutBuilder: (current, previous) => Stack(
                alignment: Alignment.topLeft,
                children: [...previous, if (current != null) current],
              ),
              child: grid,
            ),
        ],
      ),
    );
  }
}
