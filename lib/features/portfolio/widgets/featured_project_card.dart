import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../models/models.dart';
import '../../../shared/widgets/glow_card.dart';
import 'project_detail_dialog.dart';
import 'project_links.dart';
import 'tag_chip.dart';

/// Large card for a project with a case study: coloured artwork header,
/// problem statement and a call to read more.
class FeaturedProjectCard extends StatefulWidget {
  const FeaturedProjectCard({
    super.key,
    required this.project,
    required this.accent,
    required this.index,
  });

  final Project project;
  final (Color, Color) accent;
  final int index;

  @override
  State<FeaturedProjectCard> createState() => _FeaturedProjectCardState();
}

class _FeaturedProjectCardState extends State<FeaturedProjectCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    final (a, b) = widget.accent;
    final study = p.caseStudy;

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GlowCard(
        tilt: true,
        glowColor: a,
        radius: AppTheme.radiusLg,
        padding: EdgeInsets.zero,
        onTap: () => ProjectDetailDialog.show(context, p),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Artwork(
              icon: p.icon,
              logo: p.logo,
              a: a,
              b: b,
              hover: _hover,
              number: (widget.index + 1).toString().padLeft(2, '0'),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${p.company.toUpperCase()} · ${p.subtitle.toUpperCase()}',
                    style: AppTheme.label.copyWith(
                      fontSize: 11,
                      letterSpacing: 1.4,
                      color: a,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    p.name,
                    style: AppTheme.displayMedium.copyWith(fontSize: 28),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    p.description,
                    style: AppTheme.body.copyWith(fontSize: 15),
                  ),
                  if (study != null) ...[
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: a.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                        border: Border(left: BorderSide(color: a, width: 3)),
                      ),
                      child: Text(
                        study.challenge,
                        style: AppTheme.body.copyWith(
                          fontSize: 13.5,
                          fontStyle: FontStyle.italic,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final t in p.technologies)
                        TagChip(label: t, dense: true),
                    ],
                  ),
                  if (p.hasLinks || p.inDevelopment) ...[
                    const SizedBox(height: 16),
                    ProjectLinks(project: p),
                  ],
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Text(
                        'Read case study',
                        style: AppTheme.label.copyWith(
                          color: AppTheme.textPrimary,
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                      AnimatedPadding(
                        duration: const Duration(milliseconds: 220),
                        padding: EdgeInsets.only(left: _hover ? 12 : 6),
                        child: Icon(
                          Icons.arrow_forward_rounded,
                          size: 18,
                          color: a,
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
    );
  }
}

class _Artwork extends StatelessWidget {
  const _Artwork({
    required this.icon,
    this.logo,
    required this.a,
    required this.b,
    required this.hover,
    required this.number,
  });

  final IconData icon;
  final String? logo;
  final Color a;
  final Color b;
  final bool hover;
  final String number;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 170,
      child: Stack(
        fit: StackFit.expand,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [a.withValues(alpha: 0.55), b.withValues(alpha: 0.25)],
              ),
            ),
          ),
          CustomPaint(painter: _RingsPainter(color: Colors.white)),
          Positioned(
            right: 18,
            top: 10,
            child: Text(
              number,
              style: AppTheme.displayLarge.copyWith(
                fontSize: 64,
                color: Colors.white.withValues(alpha: 0.12),
              ),
            ),
          ),
          Center(
            child: AnimatedScale(
              scale: hover ? 1.12 : 1,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutBack,
              child: AnimatedRotation(
                turns: hover ? -0.02 : 0,
                duration: const Duration(milliseconds: 300),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(26),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.3),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: a.withValues(alpha: 0.5),
                        blurRadius: 40,
                      ),
                    ],
                  ),
                  child: logo == null
                      ? Icon(icon, size: 46, color: Colors.white)
                      : Container(
                          width: 72,
                          height: 72,
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              logo!,
                              fit: BoxFit.contain,
                              excludeFromSemantics: true,
                            ),
                          ),
                        ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 18,
            top: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.star_rounded,
                    size: 13,
                    color: AppTheme.amber,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Case study',
                    style: AppTheme.label.copyWith(
                      fontSize: 11,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RingsPainter extends CustomPainter {
  _RingsPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    for (var i = 1; i <= 6; i++) {
      paint.color = color.withValues(alpha: 0.10 - i * 0.012);
      canvas.drawCircle(c, 40.0 * i, paint);
    }
    final dots = Paint()..color = color.withValues(alpha: 0.25);
    for (var i = 0; i < 12; i++) {
      final ang = i / 12 * 2 * math.pi;
      canvas.drawCircle(
        c + Offset(math.cos(ang), math.sin(ang)) * 120,
        1.6,
        dots,
      );
    }
  }

  @override
  bool shouldRepaint(_RingsPainter old) => old.color != color;
}
