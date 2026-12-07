import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/layout.dart';
import '../../../shared/widgets/gradient_text.dart';

/// Fixed top bar: logo, section links on wide screens, menu on narrow ones.
class NavBar extends StatelessWidget {
  const NavBar({
    super.key,
    required this.width,
    required this.selected,
    required this.labels,
    required this.onSelect,
    required this.onResume,
    this.progress,
  });

  /// Page scroll progress 0..1, drawn as a gradient line under the bar.
  final ValueListenable<double>? progress;

  final double width;
  final int selected;
  final List<String> labels;
  final ValueChanged<int> onSelect;
  final VoidCallback onResume;

  @override
  Widget build(BuildContext context) {
    final wide = width >= LayoutBreakpoints.medium;

    final progress = this.progress;

    // A solid bar instead of a live blur: blurring an animated background
    // every frame is the most expensive thing a web page can do.
    final bar = RepaintBoundary(
      child: DecoratedBox(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.35),
              blurRadius: 20,
            ),
          ],
        ),
        child: Material(
          color: AppTheme.background.withValues(alpha: 0.92),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SafeArea(
                bottom: false,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: LayoutBreakpoints.isExpanded(width) ? 48 : 20,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      Semantics(
                        label: 'Back to top',
                        button: true,
                        onTap: () => onSelect(0),
                        excludeSemantics: true,
                        child: MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: GestureDetector(
                            onTap: () => onSelect(0),
                            child: GradientText(
                              text: '<YS/>',
                              style: AppTheme.mono(
                                const TextStyle(
                                  fontSize: 19,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const Spacer(),
                      if (wide) ...[
                        for (var i = 0; i < labels.length; i++)
                          _NavItem(
                            label: labels[i],
                            active: i == selected,
                            onTap: () => onSelect(i),
                          ),
                        const SizedBox(width: 12),
                        OutlinedButton.icon(
                          onPressed: onResume,
                          icon: const Icon(Icons.download_rounded, size: 16),
                          label: const Text('Resume'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppTheme.secondary,
                            side: const BorderSide(color: AppTheme.secondary),
                          ),
                        ),
                      ] else
                        PopupMenuButton<int>(
                          tooltip: 'Menu',
                          icon: const Icon(
                            Icons.menu_rounded,
                            color: AppTheme.textSecondary,
                          ),
                          color: AppTheme.surface,
                          onSelected: (i) =>
                              i == labels.length ? onResume() : onSelect(i),
                          itemBuilder: (context) => [
                            for (var i = 0; i < labels.length; i++)
                              PopupMenuItem(
                                value: i,
                                child: Text(labels[i], style: AppTheme.body),
                              ),
                            PopupMenuItem(
                              value: labels.length,
                              child: Text(
                                'Download resume',
                                style: AppTheme.body.copyWith(
                                  color: AppTheme.secondary,
                                ),
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
              if (progress != null)
                ValueListenableBuilder<double>(
                  valueListenable: progress,
                  builder: (_, p, _) => Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      height: 2,
                      width: width * p,
                      decoration: const BoxDecoration(
                        gradient: AppTheme.auroraGradient,
                      ),
                    ),
                  ),
                )
              else
                const SizedBox(height: 2),
            ],
          ),
        ),
      ),
    );

    return bar;
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(
          padding: EdgeInsets.zero,
          minimumSize: Size.zero,
          shape: const StadiumBorder(),
        ),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            color: active
                ? AppTheme.primary.withValues(alpha: 0.18)
                : Colors.transparent,
            border: Border.all(
              color: active
                  ? AppTheme.primary.withValues(alpha: 0.5)
                  : Colors.transparent,
            ),
          ),
          child: Text(
            label,
            style: AppTheme.label.copyWith(
              color: active ? AppTheme.textPrimary : AppTheme.textMuted,
              fontWeight: active ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
