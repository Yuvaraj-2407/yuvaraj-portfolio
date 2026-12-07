import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../models/models.dart';
import '../../../shared/widgets/glow_card.dart';
import 'project_detail_dialog.dart';
import 'project_links.dart';
import 'tag_chip.dart';

class ProjectCard extends StatelessWidget {
  const ProjectCard({super.key, required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final hasCaseStudy = project.caseStudy != null;

    return GlowCard(
      glowColor: AppTheme.secondary,
      onTap: hasCaseStudy
          ? () => ProjectDetailDialog.show(context, project)
          : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (project.screenshots.isNotEmpty) ...[
            _Screenshot(asset: project.screenshots.first, name: project.name),
            const SizedBox(height: 16),
          ],
          Row(
            children: [
              ProjectIcon(icon: project.icon, logo: project.logo),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(project.name, style: AppTheme.cardTitle),
                    Text(project.subtitle, style: AppTheme.label),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            project.company,
            style: AppTheme.label.copyWith(
              color: AppTheme.secondary,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            project.description,
            style: AppTheme.body.copyWith(fontSize: 14),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final t in project.technologies.take(5))
                TagChip(label: t, dense: true),
            ],
          ),
          if (project.hasLinks || project.inDevelopment) ...[
            const SizedBox(height: 14),
            ProjectLinks(project: project),
          ],
          if (hasCaseStudy) ...[
            const SizedBox(height: 14),
            Row(
              children: [
                Text(
                  'Read case study',
                  style: AppTheme.label.copyWith(
                    color: AppTheme.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(
                  Icons.arrow_forward_rounded,
                  size: 16,
                  color: AppTheme.textPrimary,
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// The app's real icon when there is one, otherwise a gradient tile with a
/// Material icon.
class ProjectIcon extends StatelessWidget {
  const ProjectIcon({super.key, required this.icon, this.logo, this.size = 22});

  final IconData icon;
  final String? logo;
  final double size;

  @override
  Widget build(BuildContext context) {
    final box = size * 1.9;
    final logo = this.logo;
    if (logo != null) {
      return Container(
        width: box,
        height: box,
        padding: EdgeInsets.all(box * 0.1),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(box * 0.26),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.25),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(box * 0.18),
          child: Image.asset(
            logo,
            fit: BoxFit.contain,
            excludeFromSemantics: true,
          ),
        ),
      );
    }
    return Container(
      width: box,
      height: box,
      decoration: BoxDecoration(
        gradient: AppTheme.brandGradient,
        borderRadius: BorderRadius.circular(AppTheme.radiusSm),
      ),
      child: Icon(icon, size: size, color: Colors.white),
    );
  }
}

class _Screenshot extends StatelessWidget {
  const _Screenshot({required this.asset, required this.name});

  final String asset;
  final String name;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppTheme.radiusSm),
      child: AspectRatio(
        aspectRatio: 16 / 10,
        child: ColoredBox(
          color: AppTheme.backgroundDeep,
          child: Image.asset(
            asset,
            fit: BoxFit.contain,
            semanticLabel: '$name screenshot',
          ),
        ),
      ),
    );
  }
}
