import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../models/models.dart';
import '../../../shared/widgets/glow_card.dart';

class ExperienceTile extends StatelessWidget {
  const ExperienceTile({
    super.key,
    required this.experience,
    required this.stackHeader,
  });

  final Experience experience;

  /// On narrow screens the dates go under the title instead of beside it.
  final bool stackHeader;

  @override
  Widget build(BuildContext context) {
    final current = experience.duration.contains('Present');
    final duration = Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: (current ? AppTheme.secondary : AppTheme.primary).withValues(
          alpha: 0.12,
        ),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: (current ? AppTheme.secondary : AppTheme.primary).withValues(
            alpha: 0.4,
          ),
        ),
      ),
      child: Text(
        experience.duration,
        style: AppTheme.label.copyWith(
          color: current ? AppTheme.secondary : AppTheme.textSecondary,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
    final header = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          experience.company,
          style: AppTheme.cardTitle.copyWith(fontSize: 20),
        ),
        const SizedBox(height: 4),
        Text(
          experience.role,
          style: AppTheme.body.copyWith(
            color: AppTheme.secondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        if (stackHeader) ...[const SizedBox(height: 8), duration],
      ],
    );

    return GlowCard(
      radius: AppTheme.radiusLg,
      glowColor: current ? AppTheme.secondary : AppTheme.primary,
      padding: const EdgeInsets.all(26),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (stackHeader)
            header
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: header),
                const SizedBox(width: 16),
                duration,
              ],
            ),
          const SizedBox(height: 12),
          Text(
            experience.description,
            style: AppTheme.body.copyWith(fontSize: 15),
          ),
          const SizedBox(height: 12),
          for (final h in experience.highlights)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 4),
                    child: Icon(
                      Icons.check_circle_rounded,
                      size: 16,
                      color: AppTheme.secondary,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(h, style: AppTheme.body.copyWith(fontSize: 14)),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
