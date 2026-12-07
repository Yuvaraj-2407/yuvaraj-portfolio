import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../models/models.dart';
import '../../../shared/widgets/glow_card.dart';
import 'tag_chip.dart';

class SkillCard extends StatelessWidget {
  const SkillCard({super.key, required this.category});

  final SkillCategory category;

  @override
  Widget build(BuildContext context) {
    const icons = {
      'Mobile': Icons.smartphone_rounded,
      'State & architecture': Icons.account_tree_rounded,
      'APIs & data': Icons.storage_rounded,
      'Firebase': Icons.local_fire_department_rounded,
      'Integrations': Icons.extension_rounded,
      'Testing & CI/CD': Icons.verified_rounded,
    };
    return GlowCard(
      tilt: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  gradient: AppTheme.brandGradient,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icons[category.title] ?? Icons.bolt_rounded,
                  size: 18,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  category.title,
                  style: AppTheme.cardTitle.copyWith(fontSize: 17),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [for (final s in category.skills) TagChip(label: s)],
          ),
        ],
      ),
    );
  }
}
