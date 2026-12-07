import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';

/// Small gradient pill for a skill or technology name.
class TagChip extends StatelessWidget {
  const TagChip({super.key, required this.label, this.dense = false});

  final String label;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: dense ? 8 : 10,
        vertical: dense ? 4 : 6,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primary.withValues(alpha: 0.15),
            AppTheme.secondary.withValues(alpha: 0.08),
          ],
        ),
        borderRadius: BorderRadius.circular(dense ? 8 : AppTheme.radiusSm),
        border: Border.all(color: AppTheme.primary.withValues(alpha: 0.25)),
      ),
      child: Text(
        label,
        style: AppTheme.label.copyWith(
          color: AppTheme.textSecondary,
          fontSize: dense ? 11 : 13,
        ),
      ),
    );
  }
}
