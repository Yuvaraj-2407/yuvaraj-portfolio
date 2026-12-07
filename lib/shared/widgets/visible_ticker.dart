import 'package:flutter/widgets.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../core/utils/motion.dart';

/// Runs the looping animations inside [child] only while it is on screen,
/// and isolates their repaints from the rest of the page.
class VisibleTicker extends StatefulWidget {
  const VisibleTicker({super.key, required this.child});

  final Widget child;

  @override
  State<VisibleTicker> createState() => _VisibleTickerState();
}

class _VisibleTickerState extends State<VisibleTicker> {
  final _key = UniqueKey();
  bool _visible = false;

  @override
  Widget build(BuildContext context) {
    // Nothing loops when motion is reduced, so there is nothing to pause.
    if (reduceMotion(context)) return widget.child;
    return VisibilityDetector(
      key: _key,
      onVisibilityChanged: (info) {
        final v = info.visibleFraction > 0;
        if (v != _visible && mounted) setState(() => _visible = v);
      },
      child: TickerMode(
        enabled: _visible,
        child: RepaintBoundary(child: widget.child),
      ),
    );
  }
}
