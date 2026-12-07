import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/glow_card.dart';
import '../../../shared/widgets/gradient_text.dart';

class StatChip extends StatelessWidget {
  const StatChip({
    super.key,
    required this.value,
    required this.label,
    this.width,
  });

  final String value;
  final String label;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: GlowCard(
        highlighted: true,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GradientText(
              text: value,
              style: AppTheme.displayMedium.copyWith(
                fontSize: 28,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 4),
            Text(label, style: AppTheme.label),
          ],
        ),
      ),
    );
  }
}
