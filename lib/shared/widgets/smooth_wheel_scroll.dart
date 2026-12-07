import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';

/// Turns mouse-wheel notches into a short eased glide instead of a jump.
///
/// Small deltas (trackpads, which already scroll smoothly) are applied
/// directly, so only real wheel notches are animated.
class SmoothWheelScroll extends StatefulWidget {
  const SmoothWheelScroll({
    super.key,
    required this.controller,
    required this.child,
    this.enabled = true,
  });

  final ScrollController controller;
  final Widget child;
  final bool enabled;

  @override
  State<SmoothWheelScroll> createState() => _SmoothWheelScrollState();
}

class _SmoothWheelScrollState extends State<SmoothWheelScroll> {
  double? _target;

  void _onSignal(PointerSignalEvent event) {
    if (!widget.enabled || event is! PointerScrollEvent) return;
    final dy = event.scrollDelta.dy;
    if (dy.abs() < 40) return; // let trackpads scroll natively
    // Claim the event so the scroll view doesn't also jump.
    GestureBinding.instance.pointerSignalResolver.register(event, (e) {
      final c = widget.controller;
      if (!c.hasClients) return;
      final pos = c.position;
      final from = _target ?? pos.pixels;
      final to = (from + dy * 1.1).clamp(
        pos.minScrollExtent,
        pos.maxScrollExtent,
      );
      _target = to;
      c
          .animateTo(
            to,
            duration: const Duration(milliseconds: 420),
            curve: Curves.easeOutCubic,
          )
          .whenComplete(() {
            if (_target == to) _target = null;
          });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Listener(onPointerSignal: _onSignal, child: widget.child);
  }
}
