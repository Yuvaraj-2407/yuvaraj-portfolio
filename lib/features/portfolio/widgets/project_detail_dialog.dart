import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../models/models.dart';
import 'project_card.dart';
import 'project_links.dart';
import 'tag_chip.dart';

/// Short case study: problem, what I built, the hard part, the result.
class ProjectDetailDialog extends StatelessWidget {
  const ProjectDetailDialog({super.key, required this.project});

  final Project project;

  static Future<void> show(BuildContext context, Project project) {
    return showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.7),
      builder: (_) => ProjectDetailDialog(project: project),
    );
  }

  @override
  Widget build(BuildContext context) {
    final study = project.caseStudy;
    final result = study?.result;

    return Dialog(
      backgroundColor: AppTheme.surface,
      insetPadding: const EdgeInsets.all(20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        side: const BorderSide(color: AppTheme.border),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  ProjectIcon(icon: project.icon, logo: project.logo, size: 26),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(project.name, style: AppTheme.sectionTitle),
                        Text(
                          '${project.subtitle} · ${project.company}',
                          style: AppTheme.label,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Close',
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(
                      Icons.close_rounded,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              if (study == null)
                Text(project.description, style: AppTheme.body)
              else ...[
                const _Heading('Problem'),
                Text(study.problem, style: AppTheme.body),
                const _Heading('What I built'),
                for (final item in study.built) _Bullet(item),
                const _Heading('The hard part'),
                Text(study.challenge, style: AppTheme.body),
                if (result != null) ...[
                  const _Heading('Result'),
                  Text(result, style: AppTheme.body),
                ],
              ],
              const _Heading('Tech'),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final t in project.technologies) TagChip(label: t),
                ],
              ),
              if (project.hasLinks || project.inDevelopment) ...[
                const SizedBox(height: 20),
                ProjectLinks(project: project),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 18, bottom: 8),
      child: Text(
        text.toUpperCase(),
        style: AppTheme.label.copyWith(
          color: AppTheme.secondary,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  const _Bullet(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 9),
            child: Icon(Icons.circle, size: 6, color: AppTheme.accent),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: AppTheme.body)),
        ],
      ),
    );
  }
}
