import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/motion.dart';
import '../../../shared/widgets/motion_widgets.dart';

/// A phone that cycles through miniature versions of apps I built, tilting
/// toward the cursor, with floating tech badges around it.
class PhoneShowcase extends StatefulWidget {
  const PhoneShowcase({super.key, this.scale = 1});

  final double scale;

  @override
  State<PhoneShowcase> createState() => _PhoneShowcaseState();
}

class _PhoneShowcaseState extends State<PhoneShowcase>
    with TickerProviderStateMixin {
  static const _screenCount = 3;
  static const _labels = [
    'HR · Face check-in',
    'Grocery delivery',
    'Rider tracking',
  ];

  /// Drives which screen is showing: one full cycle visits every screen.
  late final AnimationController _cycle = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3600 * _screenCount),
  );

  /// Continuous clock for small looping details (scan ring, route dot).
  late final AnimationController _clock = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 3),
  );

  Offset _tilt = Offset.zero;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (reduceMotion(context)) {
      _cycle.stop();
      _clock.stop();
    } else {
      if (!_cycle.isAnimating) _cycle.repeat();
      if (!_clock.isAnimating) _clock.repeat();
    }
  }

  @override
  void dispose() {
    _cycle.dispose();
    _clock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const w = 290.0;
    const h = 590.0;
    final still = reduceMotion(context);

    return SizedBox(
      width: (w + 160) * widget.scale,
      height: (h + 40) * widget.scale,
      child: FittedBox(
        child: SizedBox(
          width: w + 160,
          height: h + 40,
          child: MouseRegion(
            onHover: (e) {
              if (still) return;
              setState(() {
                _tilt = Offset(
                  (e.localPosition.dx / (w + 160)) * 2 - 1,
                  (e.localPosition.dy / (h + 40)) * 2 - 1,
                );
              });
            },
            onExit: (_) => setState(() => _tilt = Offset.zero),
            child: Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                // Rotating halo behind the phone.
                AnimatedBuilder(
                  animation: _clock,
                  builder: (_, _) => Transform.rotate(
                    angle: _clock.value * 2 * math.pi / 3,
                    child: Container(
                      width: 420,
                      height: 420,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: SweepGradient(
                          colors: [
                            AppTheme.primary.withValues(alpha: 0.45),
                            AppTheme.secondary.withValues(alpha: 0.05),
                            AppTheme.tertiary.withValues(alpha: 0.35),
                            AppTheme.primary.withValues(alpha: 0.45),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Container(
                  width: 400,
                  height: 400,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppTheme.background,
                    boxShadow: [
                      BoxShadow(color: AppTheme.background, blurRadius: 40),
                    ],
                  ),
                ),
                TweenAnimationBuilder<Offset>(
                  tween: Tween(end: _tilt),
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOut,
                  builder: (_, t, child) => Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()
                      ..setEntry(3, 2, 0.0009)
                      ..rotateX(-t.dy * 0.18)
                      ..rotateY(t.dx * 0.22 - 0.08),
                    child: child,
                  ),
                  child: Floating(
                    amplitude: 8,
                    periodMs: 5000,
                    child: _PhoneFrame(
                      width: w,
                      height: h,
                      child: AnimatedBuilder(
                        animation: _cycle,
                        builder: (_, _) {
                          final i =
                              (_cycle.value * _screenCount).floor() %
                              _screenCount;
                          return AnimatedSwitcher(
                            duration: const Duration(milliseconds: 600),
                            switchInCurve: Curves.easeOutCubic,
                            transitionBuilder: (child, a) {
                              // Push-style: new screen slides in from the
                              // right, old one slides out to the left.
                              final incoming = child.key == ValueKey(i);
                              return SlideTransition(
                                position: Tween(
                                  begin: incoming
                                      ? const Offset(1, 0)
                                      : const Offset(-1, 0),
                                  end: Offset.zero,
                                ).animate(a),
                                child: child,
                              );
                            },
                            child: ColoredBox(
                              key: ValueKey(i),
                              color: const Color(0xFFF5F7FB),
                              child: switch (i) {
                                0 => _AttendanceScreen(clock: _clock),
                                1 => const _GroceryScreen(),
                                _ => _RiderScreen(clock: _clock),
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
                // Floating tech badges.
                const Positioned(
                  left: 0,
                  top: 90,
                  child: Floating(
                    phase: 0.5,
                    child: _Badge(icon: Icons.flutter_dash, label: 'Flutter'),
                  ),
                ),
                const Positioned(
                  right: 0,
                  top: 170,
                  child: Floating(
                    phase: 2,
                    periodMs: 4600,
                    child: _Badge(
                      icon: Icons.hub_rounded,
                      label: 'GraphQL',
                      color: AppTheme.tertiary,
                    ),
                  ),
                ),
                const Positioned(
                  left: 10,
                  bottom: 120,
                  child: Floating(
                    phase: 3.5,
                    periodMs: 5200,
                    child: _Badge(
                      icon: Icons.layers_rounded,
                      label: 'BLoC',
                      color: AppTheme.secondary,
                    ),
                  ),
                ),
                const Positioned(
                  right: 10,
                  bottom: 60,
                  child: Floating(
                    phase: 1.2,
                    periodMs: 4300,
                    child: _Badge(
                      icon: Icons.local_fire_department_rounded,
                      label: 'Firebase',
                      color: AppTheme.amber,
                    ),
                  ),
                ),
                // Caption of the current screen.
                Positioned(
                  bottom: -4,
                  child: AnimatedBuilder(
                    animation: _cycle,
                    builder: (_, _) {
                      final i =
                          (_cycle.value * _screenCount).floor() % _screenCount;
                      return Row(
                        children: [
                          for (var d = 0; d < _screenCount; d++)
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              margin: const EdgeInsets.symmetric(horizontal: 3),
                              width: d == i ? 22 : 7,
                              height: 7,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4),
                                color: d == i
                                    ? AppTheme.secondary
                                    : AppTheme.border,
                              ),
                            ),
                          const SizedBox(width: 10),
                          SizedBox(
                            width: 180,
                            child: _one(
                              _labels[i],
                              AppTheme.label.copyWith(fontSize: 12),
                            ),
                          ),
                        ],
                      );
                    },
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

class _PhoneFrame extends StatelessWidget {
  const _PhoneFrame({
    required this.width,
    required this.height,
    required this.child,
  });

  final double width;
  final double height;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFF0B0F1A),
        borderRadius: BorderRadius.circular(46),
        border: Border.all(color: const Color(0xFF2A3350), width: 2),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primary.withValues(alpha: 0.35),
            blurRadius: 60,
            offset: const Offset(0, 30),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.6),
            blurRadius: 30,
            offset: const Offset(0, 20),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(36),
        child: Stack(
          children: [
            Positioned.fill(
              child: ColoredBox(color: const Color(0xFFF5F7FB), child: child),
            ),
            // Status bar + dynamic island.
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 12, 20, 0),
                child: Row(
                  children: [
                    Text(
                      '9:41',
                      style: AppTheme.label.copyWith(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF111827),
                      ),
                    ),
                    const Spacer(),
                    Container(
                      width: 86,
                      height: 24,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    const Spacer(),
                    const Icon(
                      Icons.signal_cellular_alt_rounded,
                      size: 14,
                      color: Color(0xFF111827),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.battery_full_rounded,
                      size: 14,
                      color: Color(0xFF111827),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({
    required this.icon,
    required this.label,
    this.color = AppTheme.primary,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: AppTheme.surfaceElevated.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.5)),
        boxShadow: [
          BoxShadow(color: color.withValues(alpha: 0.3), blurRadius: 24),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          _one(
            label,
            AppTheme.label.copyWith(
              color: AppTheme.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// ----------------------------------------------------------- mini screens

const _ink = Color(0xFF111827);
const _inkSoft = Color(0xFF6B7280);

TextStyle _t(double size, {FontWeight w = FontWeight.w600, Color c = _ink}) =>
    AppTheme.label.copyWith(
      fontSize: size,
      fontWeight: w,
      color: c,
      height: 1.2,
    );

/// Single line of text that ellipsizes instead of overflowing.
Widget _one(String text, TextStyle style) => Text(
  text,
  style: style,
  maxLines: 1,
  overflow: TextOverflow.ellipsis,
  softWrap: false,
);

class _ScreenScaffold extends StatelessWidget {
  const _ScreenScaffold({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 50, 18, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _one(title, _t(20, w: FontWeight.w800)),
          const SizedBox(height: 14),
          ...children,
        ],
      ),
    );
  }
}

class _AttendanceScreen extends StatelessWidget {
  const _AttendanceScreen({required this.clock});

  final Animation<double> clock;

  @override
  Widget build(BuildContext context) {
    return _ScreenScaffold(
      title: 'Attendance',
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF6D5DFC), Color(0xFF22D3EE)],
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _one('Good morning', _t(11, c: Colors.white70)),
                    const SizedBox(height: 2),
                    _one('Shift 9:30 – 6:30', _t(14, c: Colors.white)),
                  ],
                ),
              ),
              const Icon(Icons.wb_sunny_rounded, color: Colors.white),
            ],
          ),
        ),
        const SizedBox(height: 22),
        Center(
          child: AnimatedBuilder(
            animation: clock,
            builder: (_, _) => CustomPaint(
              painter: _ScanRingPainter(clock.value),
              child: const SizedBox(
                width: 150,
                height: 150,
                child: Center(
                  child: Icon(
                    Icons.face_retouching_natural_rounded,
                    size: 64,
                    color: Color(0xFF6D5DFC),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFFD1FAE5),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.location_on_rounded,
                  size: 13,
                  color: Color(0xFF059669),
                ),
                const SizedBox(width: 4),
                Flexible(
                  child: _one(
                    'Inside office geofence',
                    _t(10.5, c: const Color(0xFF047857)),
                  ),
                ),
              ],
            ),
          ),
        ),
        const Spacer(),
        Container(
          height: 46,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: const Color(0xFF111827),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text('Check in', style: _t(14, c: Colors.white)),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            for (final (v, l) in [
              ('22', 'Present'),
              ('2', 'Leave'),
              ('3', 'WFH'),
            ])
              Expanded(
                child: Column(
                  children: [
                    _one(v, _t(16, w: FontWeight.w800)),
                    _one(l, _t(10, w: FontWeight.w500, c: _inkSoft)),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _ScanRingPainter extends CustomPainter {
  _ScanRingPainter(this.t);

  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2 - 4;
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..color = const Color(0xFFE5E7EB),
    );
    canvas.drawArc(
      Rect.fromCircle(center: c, radius: r),
      t * 2 * math.pi,
      math.pi * 0.9,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round
        ..shader = const SweepGradient(
          colors: [Color(0xFF6D5DFC), Color(0xFF22D3EE), Color(0xFF6D5DFC)],
        ).createShader(Rect.fromCircle(center: c, radius: r)),
    );
    // Scan line sweeping over the face.
    final y = c.dy - r * 0.6 + (math.sin(t * 2 * math.pi) + 1) / 2 * r * 1.2;
    canvas.drawLine(
      Offset(c.dx - r * 0.55, y),
      Offset(c.dx + r * 0.55, y),
      Paint()
        ..strokeWidth = 2
        ..color = const Color(0xFF22D3EE).withValues(alpha: 0.8),
    );
  }

  @override
  bool shouldRepaint(_ScanRingPainter old) => old.t != t;
}

class _GroceryScreen extends StatelessWidget {
  const _GroceryScreen();

  static const _items = [
    (
      'Avocado',
      '₹120',
      Icons.eco_rounded,
      Color(0xFFDCFCE7),
      Color(0xFF16A34A),
    ),
    (
      'Milk',
      '₹56',
      Icons.local_drink_rounded,
      Color(0xFFDBEAFE),
      Color(0xFF2563EB),
    ),
    (
      'Bread',
      '₹45',
      Icons.bakery_dining_rounded,
      Color(0xFFFEF3C7),
      Color(0xFFD97706),
    ),
    (
      'Berries',
      '₹180',
      Icons.spa_rounded,
      Color(0xFFFCE7F3),
      Color(0xFFDB2777),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return _ScreenScaffold(
      title: 'Groceries',
      children: [
        Container(
          height: 38,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: Row(
            children: [
              const Icon(Icons.search_rounded, size: 16, color: _inkSoft),
              const SizedBox(width: 6),
              Expanded(
                child: _one(
                  'Search fresh items',
                  _t(11, w: FontWeight.w500, c: _inkSoft),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          clipBehavior: Clip.hardEdge,
          children: [
            for (final (i, c) in ['Fruits', 'Dairy', 'Bakery'].indexed)
              Container(
                margin: const EdgeInsets.only(right: 6),
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: i == 0 ? const Color(0xFF16A34A) : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFE5E7EB)),
                ),
                child: Text(
                  c,
                  style: _t(10.5, c: i == 0 ? Colors.white : _ink),
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
        Expanded(
          child: GridView.count(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 0.92,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              for (final (name, price, icon, bg, fg) in _items)
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: bg,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(icon, color: fg, size: 30),
                        ),
                      ),
                      const SizedBox(height: 6),
                      _one(name, _t(11.5)),
                      Row(
                        children: [
                          Expanded(child: _one(price, _t(11, c: _inkSoft))),
                          Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: const Color(0xFF16A34A),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Icon(
                              Icons.add,
                              size: 13,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Container(
          height: 46,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: const Color(0xFF16A34A),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.shopping_bag_rounded,
                color: Colors.white,
                size: 18,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _one('3 items · ₹401', _t(12.5, c: Colors.white)),
              ),
              _one('Checkout', _t(12, c: Colors.white)),
              const Icon(
                Icons.chevron_right_rounded,
                color: Colors.white,
                size: 18,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _RiderScreen extends StatelessWidget {
  const _RiderScreen({required this.clock});

  final Animation<double> clock;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: AnimatedBuilder(
            animation: clock,
            builder: (_, _) => CustomPaint(painter: _MapPainter(clock.value)),
          ),
        ),
        Positioned(
          top: 46,
          left: 14,
          right: 14,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 12,
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Color(0xFF16A34A),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(child: _one('Online', _t(12))),
                Flexible(
                  child: _one('Today ₹860', _t(12, c: const Color(0xFF16A34A))),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          left: 14,
          right: 14,
          bottom: 14,
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 16,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _one('Order #2048', _t(14, w: FontWeight.w800)),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEDE9FE),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '6 min',
                        style: _t(10.5, c: const Color(0xFF6D28D9)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                _one(
                  '2 stops · 3.4 km · Cash on delivery',
                  _t(10.5, w: FontWeight.w500, c: _inkSoft),
                ),
                const SizedBox(height: 10),
                Container(
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xFF6D5DFC),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Mark as picked up',
                    style: _t(12.5, c: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _MapPainter extends CustomPainter {
  _MapPainter(this.t);

  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = const Color(0xFFE8EEF5),
    );
    final road = Paint()
      ..color = Colors.white
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round;
    final w = size.width;
    final h = size.height;
    for (final y in [0.25, 0.48, 0.7]) {
      canvas.drawLine(Offset(0, h * y), Offset(w, h * y + 20), road);
    }
    for (final x in [0.2, 0.55, 0.85]) {
      canvas.drawLine(Offset(w * x, 0), Offset(w * x - 30, h), road);
    }
    // Park.
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.6, h * 0.29, w * 0.2, h * 0.14),
        const Radius.circular(10),
      ),
      Paint()..color = const Color(0xFFC7F0D2),
    );

    final route = Path()
      ..moveTo(w * 0.18, h * 0.66)
      ..lineTo(w * 0.53, h * 0.71)
      ..lineTo(w * 0.56, h * 0.49)
      ..lineTo(w * 0.83, h * 0.52)
      ..lineTo(w * 0.86, h * 0.27);
    canvas.drawPath(
      route,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..strokeJoin = StrokeJoin.round
        ..color = const Color(0xFF6D5DFC),
    );

    // Rider dot moving along the route, with a pulse.
    final metric = route.computeMetrics().first;
    final pos = metric.getTangentForOffset(metric.length * t)!.position;
    canvas.drawCircle(
      pos,
      10 + 10 * t,
      Paint()..color = const Color(0xFF6D5DFC).withValues(alpha: 0.3 * (1 - t)),
    );
    canvas.drawCircle(pos, 8, Paint()..color = Colors.white);
    canvas.drawCircle(pos, 5.5, Paint()..color = const Color(0xFF6D5DFC));

    // Destination pin.
    final dest = Offset(w * 0.86, h * 0.27);
    canvas.drawCircle(dest, 9, Paint()..color = const Color(0xFFEF4444));
    canvas.drawCircle(dest, 3.5, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(_MapPainter old) => old.t != t;
}
