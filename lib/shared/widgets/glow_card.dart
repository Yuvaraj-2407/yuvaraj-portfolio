import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../core/utils/motion.dart';

/// Glass card with a spotlight that follows the cursor, a glowing border on
/// hover and an optional 3D tilt toward the pointer.
class GlowCard extends StatefulWidget {
  const GlowCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(22),
    this.highlighted = false,
    this.glowColor,
    this.onTap,
    this.tilt = false,
    this.radius = AppTheme.radiusMd,
  });

  final Widget child;
  final EdgeInsets padding;
  final bool highlighted;
  final Color? glowColor;
  final VoidCallback? onTap;

  /// Tilt the card in 3D toward the cursor while hovered.
  final bool tilt;
  final double radius;

  @override
  State<GlowCard> createState() => _GlowCardState();
}

class _GlowCardState extends State<GlowCard> {
  bool _hover = false;

  /// Pointer position inside the card, -1..1 on each axis.
  Offset _pos = Offset.zero;

  void _track(Offset local) {
    final size = context.size;
    if (size == null || size.isEmpty) return;
    setState(() {
      _pos = Offset(
        (local.dx / size.width * 2 - 1).clamp(-1.0, 1.0),
        (local.dy / size.height * 2 - 1).clamp(-1.0, 1.0),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final glow = widget.glowColor ?? AppTheme.primary;
    final active = widget.highlighted || _hover;
    final tappable = widget.onTap != null;
    final still = reduceMotion(context);
    final radius = BorderRadius.circular(widget.radius);

    Matrix4 transform = Matrix4.identity();
    if (_hover && !still) {
      transform = Matrix4.translationValues(0, -6, 0);
      if (widget.tilt) {
        transform = transform
          ..multiply(
            Matrix4.identity()
              ..setEntry(3, 2, 0.0011)
              ..rotateX(-_pos.dy * 0.09)
              ..rotateY(_pos.dx * 0.09),
          );
      }
    }

    final base = AppTheme.cardDecoration(highlighted: active, glowColor: glow);

    return MouseRegion(
      cursor: tappable ? SystemMouseCursors.click : MouseCursor.defer,
      onEnter: (e) {
        _hover = true;
        _track(e.localPosition);
      },
      onHover: (e) => _track(e.localPosition),
      onExit: (_) => setState(() {
        _hover = false;
        _pos = Offset.zero;
      }),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeOutCubic,
          transform: transform,
          transformAlignment: Alignment.center,
          decoration: base.copyWith(
            borderRadius: radius,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppTheme.surfaceElevated.withValues(alpha: 0.72),
                AppTheme.surface.withValues(alpha: 0.62),
              ],
            ),
          ),
          foregroundDecoration: BoxDecoration(
            borderRadius: radius,
            gradient: _hover
                ? RadialGradient(
                    center: Alignment(_pos.dx, _pos.dy),
                    radius: 0.9,
                    colors: [
                      glow.withValues(alpha: 0.16),
                      glow.withValues(alpha: 0),
                    ],
                  )
                : null,
          ),
          child: ClipRRect(
            borderRadius: radius,
            child: Padding(
              padding: widget.padding,
              child: tappable
                  ? Semantics(button: true, child: widget.child)
                  : widget.child,
            ),
          ),
        ),
      ),
    );
  }
}
