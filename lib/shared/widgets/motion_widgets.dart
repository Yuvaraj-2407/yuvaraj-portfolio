import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../../core/theme/app_theme.dart';
import '../../core/utils/motion.dart';

/// Counts from 0 up to [value] once, with an ease-out.
class CountUp extends StatelessWidget {
  const CountUp({
    super.key,
    required this.value,
    required this.style,
    this.suffix = '',
    this.delayMs = 0,
  });

  final int value;
  final TextStyle style;
  final String suffix;
  final int delayMs;

  @override
  Widget build(BuildContext context) {
    if (reduceMotion(context)) {
      return Text('$value$suffix', style: style);
    }
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 1600 + delayMs),
      curve: Interval(delayMs / (1600 + delayMs), 1, curve: Curves.easeOutExpo),
      builder: (_, t, _) => Text('${(value * t).round()}$suffix', style: style),
    );
  }
}

/// Gradient text whose colours slowly sweep across it.
class ShimmerText extends StatefulWidget {
  const ShimmerText({
    super.key,
    required this.text,
    required this.style,
    this.textAlign,
  });

  final String text;
  final TextStyle style;
  final TextAlign? textAlign;

  @override
  State<ShimmerText> createState() => _ShimmerTextState();
}

class _ShimmerTextState extends State<ShimmerText>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (reduceMotion(context)) {
      _c.stop();
    } else if (!_c.isAnimating) {
      _c.repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, child) => ShaderMask(
        blendMode: BlendMode.srcIn,
        shaderCallback: (bounds) {
          final w = bounds.width;
          final shift = _c.value * w * 2;
          return LinearGradient(
            colors: const [
              Color(0xFFFFFFFF),
              AppTheme.primary,
              AppTheme.secondary,
              AppTheme.tertiary,
              Color(0xFFFFFFFF),
            ],
            stops: const [0, 0.25, 0.5, 0.75, 1],
            tileMode: TileMode.mirror,
          ).createShader(Rect.fromLTWH(-shift, 0, w * 2, bounds.height));
        },
        child: child,
      ),
      child: Text(
        widget.text,
        style: widget.style,
        textAlign: widget.textAlign,
      ),
    );
  }
}

/// Gently bobs its child up and down forever.
class Floating extends StatefulWidget {
  const Floating({
    super.key,
    required this.child,
    this.amplitude = 10,
    this.periodMs = 4000,
    this.phase = 0,
  });

  final Widget child;
  final double amplitude;
  final int periodMs;
  final double phase;

  @override
  State<Floating> createState() => _FloatingState();
}

class _FloatingState extends State<Floating>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: widget.periodMs),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (reduceMotion(context)) {
      _c.stop();
    } else if (!_c.isAnimating) {
      _c.repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (_, child) => Transform.translate(
        offset: Offset(
          0,
          math.sin(_c.value * 2 * math.pi + widget.phase) * widget.amplitude,
        ),
        child: child,
      ),
      child: widget.child,
    );
  }
}

/// A border whose gradient keeps rotating around the child.
class SpinningBorder extends StatefulWidget {
  const SpinningBorder({
    super.key,
    required this.child,
    this.radius = AppTheme.radiusLg,
    this.width = 1.5,
    this.fill = AppTheme.surface,
  });

  final Widget child;
  final double radius;
  final double width;
  final Color fill;

  @override
  State<SpinningBorder> createState() => _SpinningBorderState();
}

class _SpinningBorderState extends State<SpinningBorder>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 5),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (reduceMotion(context)) {
      _c.stop();
    } else if (!_c.isAnimating) {
      _c.repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final r = BorderRadius.circular(widget.radius);
    return AnimatedBuilder(
      animation: _c,
      builder: (_, child) => DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: r,
          gradient: SweepGradient(
            transform: GradientRotation(_c.value * 2 * math.pi),
            colors: const [
              AppTheme.primary,
              AppTheme.secondary,
              Colors.transparent,
              AppTheme.tertiary,
              AppTheme.primary,
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: AppTheme.primary.withValues(alpha: 0.25),
              blurRadius: 60,
              spreadRadius: -10,
            ),
          ],
        ),
        child: child,
      ),
      child: Padding(
        padding: EdgeInsets.all(widget.width),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: widget.fill,
            borderRadius: BorderRadius.circular(widget.radius - widget.width),
          ),
          child: widget.child,
        ),
      ),
    );
  }
}

/// Endless horizontal ticker of [children]; edges fade out.
class Marquee extends StatefulWidget {
  const Marquee({
    super.key,
    required this.children,
    this.speed = 40,
    this.reverse = false,
    this.gap = 14,
  });

  final List<Widget> children;

  /// Pixels per second.
  final double speed;
  final bool reverse;
  final double gap;

  @override
  State<Marquee> createState() => _MarqueeState();
}

class _MarqueeState extends State<Marquee> with SingleTickerProviderStateMixin {
  final _scroll = ScrollController();
  Ticker? _ticker;
  bool _paused = false;
  Duration _last = Duration.zero;
  double _offset = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (reduceMotion(context)) {
      _ticker?.stop();
    } else {
      _ticker ??= createTicker(_tick);
      if (!_ticker!.isActive) _ticker!.start();
    }
  }

  void _tick(Duration elapsed) {
    final dt = (elapsed - _last).inMicroseconds / 1e6;
    _last = elapsed;
    if (_paused || !_scroll.hasClients) return;
    final pos = _scroll.position;
    // The first ticks can arrive before the scroll view has been laid out.
    if (!pos.hasContentDimensions || !pos.hasViewportDimension) return;
    // Content is the children repeated 4×; loop on the half-way point.
    final half = (pos.maxScrollExtent + pos.viewportDimension) / 2;
    if (half <= 0) return;
    _offset = (_offset + widget.speed * dt) % half;
    _scroll.jumpTo(widget.reverse ? half - _offset : _offset);
  }

  @override
  void dispose() {
    _ticker?.dispose();
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = [
      for (var r = 0; r < 4; r++)
        for (final c in widget.children)
          Padding(
            padding: EdgeInsets.only(right: widget.gap),
            child: c,
          ),
    ];
    return MouseRegion(
      onEnter: (_) => _paused = true,
      onExit: (_) => _paused = false,
      child: ShaderMask(
        blendMode: BlendMode.dstIn,
        shaderCallback: (b) => const LinearGradient(
          colors: [
            Colors.transparent,
            Colors.white,
            Colors.white,
            Colors.transparent,
          ],
          stops: [0, 0.08, 0.92, 1],
        ).createShader(b),
        child: SingleChildScrollView(
          controller: _scroll,
          scrollDirection: Axis.horizontal,
          physics: const NeverScrollableScrollPhysics(),
          child: Row(children: items),
        ),
      ),
    );
  }
}
