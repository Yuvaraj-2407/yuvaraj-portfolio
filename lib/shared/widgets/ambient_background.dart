import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

/// Full-screen backdrop: aurora glows, a faint grid and a field of stars,
/// plus a soft spotlight that follows the cursor.
///
/// The backdrop itself is painted once (it only repaints when the window
/// is resized); only the small spotlight layer repaints, and only when the
/// mouse moves. This keeps scrolling smooth on slower laptops and phones.
class AmbientBackground extends StatelessWidget {
  const AmbientBackground({super.key, this.pointer});

  /// Cursor position in global coordinates, or null when outside the window.
  final ValueListenable<Offset?>? pointer;

  @override
  Widget build(BuildContext context) {
    final pointer = this.pointer;
    final showStars = MediaQuery.sizeOf(context).width >= 600;

    return IgnorePointer(
      child: Stack(
        fit: StackFit.expand,
        children: [
          RepaintBoundary(
            child: CustomPaint(painter: _BackdropPainter(stars: showStars)),
          ),
          if (pointer != null)
            RepaintBoundary(
              child: CustomPaint(painter: _SpotlightPainter(pointer)),
            ),
        ],
      ),
    );
  }
}

class _BackdropPainter extends CustomPainter {
  _BackdropPainter({required this.stars});

  final bool stars;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final w = size.width;
    final h = size.height;

    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF0A1020),
            AppTheme.backgroundDeep,
            AppTheme.background,
          ],
        ).createShader(rect),
    );

    void orb(Color c, double r, Offset center) {
      canvas.drawCircle(
        center,
        r,
        Paint()
          ..shader = RadialGradient(colors: [c, c.withValues(alpha: 0)])
              .createShader(Rect.fromCircle(center: center, radius: r)),
      );
    }

    orb(
      AppTheme.primary.withValues(alpha: 0.26),
      w * 0.38 + 160,
      Offset(w * 0.12, h * 0.1),
    );
    orb(
      AppTheme.secondary.withValues(alpha: 0.16),
      w * 0.34 + 180,
      Offset(w * 0.88, h * 0.48),
    );
    orb(
      AppTheme.tertiary.withValues(alpha: 0.10),
      w * 0.26 + 140,
      Offset(w * 0.42, h * 0.98),
    );

    // Faint grid fading out toward the bottom.
    const cell = 64.0;
    final grid = Paint()..strokeWidth = 1;
    for (var y = 0.0; y < h; y += cell) {
      grid.color = Colors.white.withValues(
        alpha: (1 - y / h).clamp(0.0, 1.0) * 0.03,
      );
      canvas.drawLine(Offset(0, y), Offset(w, y), grid);
    }
    grid.color = Colors.white.withValues(alpha: 0.022);
    for (var x = 0.0; x < w; x += cell) {
      canvas.drawLine(Offset(x, 0), Offset(x, h * 0.7), grid);
    }

    if (!stars) return;

    // A fixed constellation of stars with a few faint links.
    final rnd = math.Random(7);
    final pts = [
      for (var i = 0; i < 40; i++)
        Offset(rnd.nextDouble() * w, rnd.nextDouble() * h),
    ];
    final link = Paint()..strokeWidth = 0.8;
    for (var i = 0; i < pts.length; i++) {
      for (var j = i + 1; j < pts.length; j++) {
        final d = (pts[i] - pts[j]).distance;
        if (d < 140) {
          link.color = AppTheme.secondary.withValues(
            alpha: (1 - d / 140) * 0.08,
          );
          canvas.drawLine(pts[i], pts[j], link);
        }
      }
    }
    final dot = Paint();
    for (final p in pts) {
      dot.color = Colors.white.withValues(alpha: 0.2 + rnd.nextDouble() * 0.35);
      canvas.drawCircle(p, 0.7 + rnd.nextDouble() * 1.3, dot);
    }
  }

  @override
  bool shouldRepaint(_BackdropPainter old) => old.stars != stars;
}

class _SpotlightPainter extends CustomPainter {
  _SpotlightPainter(this.pointer) : super(repaint: pointer);

  final ValueListenable<Offset?> pointer;

  @override
  void paint(Canvas canvas, Size size) {
    final cursor = pointer.value;
    if (cursor == null) return;
    const r = 340.0;
    canvas.drawCircle(
      cursor,
      r,
      Paint()
        ..shader = RadialGradient(
          colors: [
            AppTheme.primary.withValues(alpha: 0.13),
            AppTheme.secondary.withValues(alpha: 0.035),
            Colors.transparent,
          ],
          stops: const [0, 0.45, 1],
        ).createShader(Rect.fromCircle(center: cursor, radius: r)),
    );
  }

  @override
  bool shouldRepaint(_SpotlightPainter old) => false;
}
