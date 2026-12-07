import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/links.dart';
import '../../../models/models.dart';

/// Play Store / App Store / live / source links for a project. Shows only
/// the links that exist, and nothing at all when there are none.
class ProjectLinks extends StatelessWidget {
  const ProjectLinks({super.key, required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final links = <(String, IconData, String)>[
      if (project.playStoreUrl case final url?)
        ('Google Play', Icons.android_rounded, url),
      if (project.appStoreUrl case final url?)
        ('App Store', Icons.apple_rounded, url),
      if (project.liveUrl case final url?)
        ('Live site', Icons.open_in_new_rounded, url),
      if (project.repoUrl case final url?) ('Source', Icons.code_rounded, url),
    ];
    if (links.isEmpty && !project.inDevelopment) {
      return const SizedBox.shrink();
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final (label, icon, url) in links)
          _LinkPill(label: label, icon: icon, url: url),
        if (project.inDevelopment) const _InDevelopmentTag(),
      ],
    );
  }
}

class _LinkPill extends StatelessWidget {
  const _LinkPill({required this.label, required this.icon, required this.url});

  final String label;
  final IconData icon;
  final String url;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      link: true,
      label: label,
      onTap: () => openLink(url),
      excludeSemantics: true,
      child: Material(
        color: AppTheme.surfaceElevated,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: const BorderSide(color: AppTheme.border),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          mouseCursor: SystemMouseCursors.click,
          onTap: () => openLink(url),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 15, color: AppTheme.secondary),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    label,
                    style: AppTheme.label.copyWith(color: AppTheme.secondary),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Non-clickable tag for an app that is still being built.
class _InDevelopmentTag extends StatelessWidget {
  const _InDevelopmentTag();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.tertiary.withValues(alpha: 0.45)),
        color: AppTheme.tertiary.withValues(alpha: 0.10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.construction_rounded,
            size: 15,
            color: AppTheme.tertiary,
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              'In development',
              style: AppTheme.label.copyWith(color: AppTheme.tertiary),
            ),
          ),
        ],
      ),
    );
  }
}
