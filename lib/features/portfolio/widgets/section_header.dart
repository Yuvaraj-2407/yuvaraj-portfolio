import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';

/// Section title with a numbered mono eyebrow and a gradient underline.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.eyebrow,
  });

  final String title;
  final String? subtitle;

  /// Small label above the title, e.g. the section number.
  final String? eyebrow;

  @override
  Widget build(BuildContext context) {
    final subtitle = this.subtitle;
    final eyebrow = this.eyebrow;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (eyebrow != null) ...[
          Row(
            children: [
              Text(
                eyebrow,
                style: AppTheme.mono(
                  const TextStyle(
                    fontSize: 14,
                    color: AppTheme.secondary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Container(
                width: 40,
                height: 1.5,
                decoration: const BoxDecoration(
                  gradient: AppTheme.brandGradient,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
        ],
        Semantics(
          header: true,
          child: Text(title, style: AppTheme.sectionTitle),
        ),
        const SizedBox(height: 10),
        Container(
          width: 72,
          height: 4,
          decoration: BoxDecoration(
            gradient: AppTheme.auroraGradient,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 16),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Text(subtitle, style: AppTheme.body.copyWith(fontSize: 16)),
          ),
        ],
      ],
    );
  }
}
