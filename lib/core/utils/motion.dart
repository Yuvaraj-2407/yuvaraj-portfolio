import 'package:flutter/widgets.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// True when the user asked the OS to reduce motion. Every decorative
/// animation on the site checks this first.
bool reduceMotion(BuildContext context) =>
    MediaQuery.maybeDisableAnimationsOf(context) ?? false;

extension EntranceAnimation on Widget {
  /// Fade + slide in on first build, unless the user prefers reduced motion.
  Widget entrance(
    BuildContext context, {
    int delayMs = 0,
    double slideY = 0.15,
    double slideX = 0,
  }) {
    if (reduceMotion(context)) return this;
    return animate(delay: Duration(milliseconds: delayMs))
        .fadeIn(duration: 550.ms, curve: Curves.easeOutCubic)
        .slide(
          begin: Offset(slideX, slideY),
          end: Offset.zero,
          duration: 550.ms,
          curve: Curves.easeOutCubic,
        );
  }
}
