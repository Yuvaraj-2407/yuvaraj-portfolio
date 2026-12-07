import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/layout.dart';
import '../../../data/portfolio_data.dart';
import '../../../shared/widgets/glow_card.dart';
import '../../../shared/widgets/profile_photo.dart';
import '../../../shared/widgets/reveal.dart';
import '../../../shared/widgets/visible_ticker.dart';
import '../widgets/responsive_wrap.dart';
import '../widgets/section_header.dart';
import '../widgets/skill_card.dart';
import '../widgets/code_card.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key, required this.padding, required this.width});

  final EdgeInsets padding;
  final double width;

  @override
  Widget build(BuildContext context) {
    final contentW = LayoutBreakpoints.contentWidth(width, padding);
    final wide = LayoutBreakpoints.isExpanded(width);
    final compact = LayoutBreakpoints.isCompact(width);

    final bio = GlowCard(
      highlighted: true,
      radius: AppTheme.radiusLg,
      padding: EdgeInsets.all(compact ? 22 : 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 22,
            runSpacing: 18,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              ProfilePhoto(size: compact ? 96 : 120),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Text(
                  'I turn product ideas into fast, polished apps people '
                  'actually use.',
                  style: AppTheme.cardTitle.copyWith(
                    fontSize: compact ? 20 : 24,
                    height: 1.35,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Text(PortfolioData.bio, style: AppTheme.body),
          ),
          const SizedBox(height: 22),
          Wrap(
            spacing: 18,
            runSpacing: 10,
            children: [
              for (final (icon, text) in const [
                (Icons.rocket_launch_rounded, 'Idea to store release'),
                (Icons.speed_rounded, 'Smooth on mid-range phones'),
                (Icons.architecture_rounded, 'Clean, testable code'),
              ])
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(icon, size: 18, color: AppTheme.secondary),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        text,
                        style: AppTheme.label.copyWith(
                          color: AppTheme.textPrimary,
                          fontSize: 13.5,
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ],
      ),
    );

    return Padding(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Reveal(
            child: SectionHeader(
              eyebrow: '01',
              title: 'About',
              subtitle: 'Background & skills',
            ),
          ),
          const SizedBox(height: 36),
          if (wide)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: Reveal(delayMs: 80, child: bio)),
                const SizedBox(width: 20),
                const SizedBox(
                  width: 470,
                  child: Reveal(
                    delayMs: 200,
                    child: VisibleTicker(child: CodeCard()),
                  ),
                ),
              ],
            )
          else ...[
            Reveal(delayMs: 80, child: bio),
            const SizedBox(height: 20),
            const Reveal(delayMs: 160, child: VisibleTicker(child: CodeCard())),
          ],
          const SizedBox(height: 28),
          ResponsiveWrap(
            width: contentW,
            children: [
              for (final (i, c) in PortfolioData.skillCategories.indexed)
                Reveal(
                  delayMs: 80 + (i % 3) * 80,
                  child: SkillCard(category: c),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
