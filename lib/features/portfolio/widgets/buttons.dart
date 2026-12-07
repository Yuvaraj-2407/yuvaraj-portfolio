import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';

/// Filled gradient call-to-action.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
  });

  final String label;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return _HoverButton(
      label: label,
      icon: icon,
      onTap: onTap,
      foreground: AppTheme.backgroundDeep,
      decorationBuilder: (hover) => BoxDecoration(
        gradient: AppTheme.brandGradient,
        borderRadius: BorderRadius.circular(AppTheme.radiusSm),
        boxShadow: [
          if (hover)
            BoxShadow(
              color: AppTheme.primary.withValues(alpha: 0.45),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
        ],
      ),
    );
  }
}

/// Outlined secondary action.
class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
  });

  final String label;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return _HoverButton(
      label: label,
      icon: icon,
      onTap: onTap,
      foreground: AppTheme.textPrimary,
      decorationBuilder: (hover) => BoxDecoration(
        borderRadius: BorderRadius.circular(AppTheme.radiusSm),
        border: Border.all(
          color: hover ? AppTheme.secondary : AppTheme.border,
          width: 1.5,
        ),
        color: hover
            ? AppTheme.secondary.withValues(alpha: 0.08)
            : Colors.transparent,
      ),
    );
  }
}

class _HoverButton extends StatefulWidget {
  const _HoverButton({
    required this.label,
    required this.onTap,
    required this.foreground,
    required this.decorationBuilder,
    this.icon,
  });

  final String label;
  final VoidCallback onTap;
  final Color foreground;
  final BoxDecoration Function(bool hover) decorationBuilder;
  final IconData? icon;

  @override
  State<_HoverButton> createState() => _HoverButtonState();
}

class _HoverButtonState extends State<_HoverButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final icon = widget.icon;

    return Semantics(
      button: true,
      label: widget.label,
      onTap: widget.onTap,
      excludeSemantics: true,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
            decoration: widget.decorationBuilder(_hover),
            transform: _hover
                ? Matrix4.translationValues(0, -2, 0)
                : Matrix4.identity(),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(icon, size: 18, color: widget.foreground),
                  const SizedBox(width: 8),
                ],
                Flexible(
                  child: Text(
                    widget.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.cardTitle.copyWith(
                      fontSize: 15,
                      color: widget.foreground,
                    ),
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
