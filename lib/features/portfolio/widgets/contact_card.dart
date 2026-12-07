import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/glow_card.dart';

class ContactCard extends StatelessWidget {
  const ContactCard({
    super.key,
    required this.width,
    required this.icon,
    required this.title,
    required this.value,
    this.onTap,
  });

  final double width;
  final IconData icon;
  final String title;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: GlowCard(
        glowColor: AppTheme.secondary,
        tilt: true,
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppTheme.secondary.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppTheme.secondary.withValues(alpha: 0.35),
                ),
              ),
              child: Icon(icon, color: AppTheme.secondary, size: 22),
            ),
            const SizedBox(height: 12),
            Text(title, style: AppTheme.label),
            const SizedBox(height: 4),
            Text(
              value,
              style: AppTheme.body.copyWith(color: AppTheme.textPrimary),
            ),
          ],
        ),
      ),
    );
  }
}
