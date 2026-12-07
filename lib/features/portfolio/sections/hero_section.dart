import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/layout.dart';
import '../../../core/utils/links.dart';
import '../../../core/utils/motion.dart';
import '../../../data/portfolio_data.dart';
import '../../../shared/widgets/motion_widgets.dart';
import '../../../shared/widgets/profile_photo.dart';
import '../../../shared/widgets/visible_ticker.dart';
import '../widgets/buttons.dart';
import '../widgets/icon_link.dart';
import '../widgets/phone_showcase.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.width,
    required this.padding,
    required this.onProjects,
  });

  final double width;
  final EdgeInsets padding;
  final VoidCallback onProjects;

  static const _roles = [
    'production Flutter apps.',
    'pixel-perfect mobile UI.',
    'apps shipped to the stores.',
    'clean, testable architecture.',
  ];

  @override
  Widget build(BuildContext context) {
    final isDesktop = LayoutBreakpoints.isExpanded(width);
    final isCompact = LayoutBreakpoints.isCompact(width);
    final align = isDesktop
        ? CrossAxisAlignment.start
        : CrossAxisAlignment.center;
    final wrapAlign = isDesktop ? WrapAlignment.start : WrapAlignment.center;
    final textAlign = isDesktop ? TextAlign.start : TextAlign.center;
    final headline = isDesktop
        ? AppTheme.displayLarge
        : AppTheme.displayLarge.copyWith(fontSize: isCompact ? 48 : 64);

    final text = Column(
      crossAxisAlignment: align,
      mainAxisSize: MainAxisSize.min,
      children: [
        Wrap(
          spacing: 16,
          runSpacing: 14,
          alignment: wrapAlign,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            ProfilePhoto(size: isCompact ? 76 : 88),
            const _AvailabilityBadge(),
          ],
        ).entrance(context),
        const SizedBox(height: 24),
        Text(
          "Hi, I'm",
          style: AppTheme.mono(
            const TextStyle(fontSize: 16, color: AppTheme.secondary),
          ),
        ).entrance(context, delayMs: 80),
        const SizedBox(height: 6),
        Semantics(
          header: true,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: isDesktop ? Alignment.centerLeft : Alignment.center,
            child: VisibleTicker(
              child: ShimmerText(text: PortfolioData.name, style: headline),
            ),
          ),
        ).entrance(context, delayMs: 140, slideY: 0.3),
        const SizedBox(height: 10),
        _RoleLine(
          roles: _roles,
          large: !isCompact,
          center: !isDesktop,
        ).entrance(context, delayMs: 260),
        const SizedBox(height: 22),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 540),
          child: Text(
            PortfolioData.shortBio,
            style: AppTheme.body.copyWith(fontSize: isCompact ? 16 : 18),
            textAlign: textAlign,
          ),
        ).entrance(context, delayMs: 380),
        const SizedBox(height: 34),
        Wrap(
          spacing: 14,
          runSpacing: 14,
          alignment: wrapAlign,
          children: [
            PrimaryButton(
              label: 'View projects',
              icon: Icons.arrow_downward_rounded,
              onTap: onProjects,
            ),
            SecondaryButton(
              label: 'Download resume',
              icon: Icons.download_rounded,
              onTap: openResume,
            ),
          ],
        ).entrance(context, delayMs: 500),
        const SizedBox(height: 28),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: wrapAlign,
          children: [
            for (final link in PortfolioData.socialLinks)
              IconLink(icon: link.icon, url: link.url, label: link.name),
          ],
        ).entrance(context, delayMs: 600),
        const SizedBox(height: 40),
        _Stats(
          center: !isDesktop,
          compact: isCompact,
        ).entrance(context, delayMs: 700),
      ],
    );

    final phone = VisibleTicker(
      child: PhoneShowcase(scale: isDesktop ? 1 : (isCompact ? 0.7 : 0.85)),
    ).entrance(context, delayMs: 300, slideY: 0.1);

    return Padding(
      padding: padding.copyWith(top: padding.top + 70),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight:
              MediaQuery.sizeOf(context).height * (isDesktop ? 0.85 : 0.6),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isDesktop)
              Row(
                children: [
                  Expanded(child: text),
                  const SizedBox(width: 24),
                  phone,
                ],
              )
            else ...[
              text,
              const SizedBox(height: 48),
              phone,
            ],
            if (isDesktop) ...[const SizedBox(height: 24), const _ScrollCue()],
          ],
        ),
      ),
    );
  }
}

class _AvailabilityBadge extends StatelessWidget {
  const _AvailabilityBadge();

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF10B981);
    Widget dot = Container(
      width: 8,
      height: 8,
      decoration: const BoxDecoration(color: green, shape: BoxShape.circle),
    );
    if (!reduceMotion(context)) {
      dot = Stack(
        alignment: Alignment.center,
        children: [
          Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: green,
                  shape: BoxShape.circle,
                ),
              )
              .animate(onPlay: (c) => c.repeat())
              .scale(end: const Offset(2.6, 2.6), duration: 1400.ms)
              .fadeOut(duration: 1400.ms),
          dot,
        ],
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: green.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: green.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(width: 10, height: 10, child: Center(child: dot)),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              PortfolioData.availability,
              style: AppTheme.label.copyWith(color: const Color(0xFFA7F3D0)),
            ),
          ),
        ],
      ),
    );
  }
}

/// "I build" + typed role phrases, or one static line for reduced motion.
class _RoleLine extends StatelessWidget {
  const _RoleLine({
    required this.roles,
    required this.large,
    required this.center,
  });

  final List<String> roles;
  final bool large;
  final bool center;

  @override
  Widget build(BuildContext context) {
    final size = large ? 28.0 : 21.0;
    final base = AppTheme.cardTitle.copyWith(
      fontSize: size,
      color: AppTheme.textSecondary,
      fontWeight: FontWeight.w500,
    );
    final typed = base.copyWith(
      color: AppTheme.textPrimary,
      fontWeight: FontWeight.w700,
    );

    final Widget rolling = reduceMotion(context)
        ? Text(roles.first, style: typed)
        : DefaultTextStyle(
            style: typed,
            child: AnimatedTextKit(
              repeatForever: true,
              pause: const Duration(milliseconds: 1400),
              animatedTexts: [
                for (final r in roles)
                  TypewriterAnimatedText(
                    r,
                    speed: const Duration(milliseconds: 55),
                    cursor: '▍',
                  ),
              ],
            ),
          );

    final role = Text(
      PortfolioData.role.toUpperCase(),
      style: AppTheme.mono(
        TextStyle(
          fontSize: large ? 14 : 12,
          letterSpacing: 3,
          fontWeight: FontWeight.w600,
          color: AppTheme.secondary,
        ),
      ),
    );

    final lead = Text('I build ', style: base);
    final line = large
        ? SizedBox(
            height: size * 1.5,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: center
                  ? MainAxisAlignment.center
                  : MainAxisAlignment.start,
              children: [
                lead,
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: rolling,
                  ),
                ),
              ],
            ),
          )
        : SizedBox(
            height: size * 3,
            child: Column(
              children: [
                lead,
                Flexible(
                  child: FittedBox(fit: BoxFit.scaleDown, child: rolling),
                ),
              ],
            ),
          );

    return Column(
      crossAxisAlignment: center
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [role, const SizedBox(height: 12), line],
    );
  }
}

class _Stats extends StatelessWidget {
  const _Stats({required this.center, required this.compact});

  final bool center;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final valueStyle = AppTheme.displayMedium.copyWith(
      fontSize: compact ? 30 : 38,
      color: AppTheme.textPrimary,
    );
    final stats = [
      (PortfolioData.yearsExperience, '+', 'Years of\nFlutter'),
      (PortfolioData.storeAppsCount, '', 'Apps live on\nthe stores'),
      (PortfolioData.projectCount, '', 'Apps & projects\nbuilt'),
    ];

    return Wrap(
      alignment: center ? WrapAlignment.center : WrapAlignment.start,
      spacing: compact ? 22 : 36,
      runSpacing: 16,
      children: [
        for (final (i, (v, suffix, label)) in stats.indexed)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ShaderMask(
                blendMode: BlendMode.srcIn,
                shaderCallback: AppTheme.brandGradient.createShader,
                child: CountUp(
                  value: v,
                  suffix: suffix,
                  style: valueStyle,
                  delayMs: 700 + i * 150,
                ),
              ),
              const SizedBox(width: 10),
              Text(label, style: AppTheme.label.copyWith(height: 1.3)),
            ],
          ),
      ],
    );
  }
}

class _ScrollCue extends StatelessWidget {
  const _ScrollCue();

  @override
  Widget build(BuildContext context) {
    Widget wheel = Container(
      width: 4,
      height: 8,
      decoration: BoxDecoration(
        color: AppTheme.secondary,
        borderRadius: BorderRadius.circular(2),
      ),
    );
    if (!reduceMotion(context)) {
      wheel = wheel
          .animate(onPlay: (c) => c.repeat())
          .moveY(begin: 0, end: 12, duration: 1200.ms, curve: Curves.easeInOut)
          .fadeOut(duration: 1200.ms);
    }
    return Column(
      children: [
        Container(
          width: 24,
          height: 38,
          padding: const EdgeInsets.only(top: 7),
          alignment: Alignment.topCenter,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppTheme.textMuted, width: 1.5),
          ),
          child: wheel,
        ),
        const SizedBox(height: 8),
        Text('Scroll', style: AppTheme.label.copyWith(fontSize: 11)),
      ],
    );
  }
}
