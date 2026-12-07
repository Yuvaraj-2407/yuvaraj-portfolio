import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/portfolio_data.dart';
import '../../../shared/widgets/motion_widgets.dart';

/// Two rows of technologies scrolling in opposite directions.
class TechMarquee extends StatelessWidget {
  const TechMarquee({super.key});

  @override
  Widget build(BuildContext context) {
    final tech = PortfolioData.marqueeTech;
    final half = tech.length ~/ 2;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 28),
      child: Column(
        children: [
          SizedBox(
            height: 46,
            child: Marquee(
              speed: 36,
              children: [for (final t in tech) _Pill(label: t)],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 46,
            child: Marquee(
              speed: 28,
              reverse: true,
              children: [
                for (final t in [...tech.skip(half), ...tech.take(half)])
                  _Pill(label: t, outlined: true),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.label, this.outlined = false});

  final String label;
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        color: outlined
            ? Colors.transparent
            : AppTheme.surfaceElevated.withValues(alpha: 0.7),
        border: Border.all(
          color: outlined
              ? AppTheme.primary.withValues(alpha: 0.35)
              : AppTheme.border,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.auto_awesome_rounded,
            size: 14,
            color: outlined ? AppTheme.primary : AppTheme.secondary,
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: AppTheme.label.copyWith(
              fontSize: 14,
              color: AppTheme.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
