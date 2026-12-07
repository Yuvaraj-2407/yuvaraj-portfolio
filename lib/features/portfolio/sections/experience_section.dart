import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/utils/motion.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/layout.dart';
import '../../../data/portfolio_data.dart';
import '../../../models/models.dart';
import '../../../shared/widgets/glow_card.dart';
import '../../../shared/widgets/reveal.dart';
import '../../../shared/widgets/visible_ticker.dart';
import '../widgets/experience_tile.dart';
import '../widgets/section_header.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({
    super.key,
    required this.padding,
    required this.width,
  });

  final EdgeInsets padding;
  final double width;

  @override
  Widget build(BuildContext context) {
    final contentW = LayoutBreakpoints.contentWidth(width, padding);
    final eduWidth = LayoutBreakpoints.isExpanded(width)
        ? (contentW - 16) / 2
        : contentW;

    return Padding(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Reveal(
            child: SectionHeader(
              eyebrow: '03',
              title: 'Experience',
              subtitle: "Where I've worked",
            ),
          ),
          const SizedBox(height: 28),
          for (final (i, e) in PortfolioData.experiences.indexed)
            Reveal(
              delayMs: 80 + i * 120,
              child: _TimelineEntry(
                current: i == 0,
                last: i == PortfolioData.experiences.length - 1,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: ExperienceTile(
                    experience: e,
                    stackHeader: LayoutBreakpoints.isCompact(width),
                  ),
                ),
              ),
            ),
          const SizedBox(height: 24),
          const Reveal(child: SectionHeader(title: 'Education')),
          const SizedBox(height: 20),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              for (final (i, e) in PortfolioData.education.indexed)
                Reveal(
                  delayMs: 80 + i * 100,
                  child: SizedBox(
                    width: eduWidth,
                    child: _EducationCard(education: e),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Left rail of the timeline: a glowing node and a gradient line that
/// draws itself downward when the entry appears.
class _TimelineEntry extends StatelessWidget {
  const _TimelineEntry({
    required this.child,
    required this.current,
    required this.last,
  });

  final Widget child;
  final bool current;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final still = reduceMotion(context);
    final color = current ? AppTheme.secondary : AppTheme.primary;

    Widget node = Container(
      width: 16,
      height: 16,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppTheme.background,
        border: Border.all(color: color, width: 3),
        boxShadow: [
          BoxShadow(color: color.withValues(alpha: 0.6), blurRadius: 14),
        ],
      ),
    );
    if (current && !still) {
      node = VisibleTicker(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: color,
                  ),
                )
                .animate(onPlay: (c) => c.repeat())
                .scale(end: const Offset(2.4, 2.4), duration: 1600.ms)
                .fadeOut(duration: 1600.ms),
            node,
          ],
        ),
      );
    }

    final line = Container(
      width: 2,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            color,
            AppTheme.primary.withValues(alpha: last ? 0 : 0.4),
          ],
        ),
      ),
    );

    // The tile sets the height; the rail is positioned to fill it, so no
    // intrinsic layout pass is needed.
    return Stack(
      children: [
        Padding(padding: const EdgeInsets.only(left: 46), child: child),
        Positioned(
          left: 0,
          top: 0,
          bottom: 0,
          width: 32,
          child: Column(
            children: [
              const SizedBox(height: 26),
              SizedBox(width: 40, height: 16, child: Center(child: node)),
              const SizedBox(height: 6),
              Expanded(
                child: still
                    ? line
                    : TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: 1),
                        duration: const Duration(milliseconds: 1100),
                        curve: Curves.easeOutCubic,
                        builder: (_, t, child) => Align(
                          alignment: Alignment.topCenter,
                          child: FractionallySizedBox(
                            heightFactor: t,
                            child: child,
                          ),
                        ),
                        child: line,
                      ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _EducationCard extends StatelessWidget {
  const _EducationCard({required this.education});

  final Education education;

  @override
  Widget build(BuildContext context) {
    final score = education.score;

    return GlowCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(education.degree, style: AppTheme.cardTitle),
          const SizedBox(height: 6),
          Text(
            education.institution,
            style: AppTheme.body.copyWith(fontSize: 14),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(education.duration, style: AppTheme.label),
              const Spacer(),
              if (score != null)
                Text(
                  score,
                  style: AppTheme.label.copyWith(color: AppTheme.textPrimary),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
