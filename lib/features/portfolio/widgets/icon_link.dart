import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/links.dart';
import '../../../shared/widgets/glow_card.dart';

/// Square icon button that opens an external link, with a tooltip and a
/// screen-reader label.
class IconLink extends StatelessWidget {
  const IconLink({
    super.key,
    required this.icon,
    required this.url,
    required this.label,
  });

  final IconData icon;
  final String url;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: label,
      child: Semantics(
        link: true,
        label: label,
        onTap: () => openLink(url),
        excludeSemantics: true,
        child: GlowCard(
          padding: const EdgeInsets.all(12),
          onTap: () => openLink(url),
          child: Icon(icon, size: 20, color: AppTheme.textSecondary),
        ),
      ),
    );
  }
}
