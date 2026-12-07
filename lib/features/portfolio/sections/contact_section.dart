import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/layout.dart';
import '../../../core/utils/links.dart';
import '../../../data/portfolio_data.dart';
import '../../../shared/widgets/motion_widgets.dart';
import '../../../shared/widgets/reveal.dart';
import '../../../shared/widgets/visible_ticker.dart';
import '../widgets/buttons.dart';
import '../widgets/contact_card.dart';
import '../widgets/section_header.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key, required this.padding, required this.width});

  final EdgeInsets padding;
  final double width;

  @override
  Widget build(BuildContext context) {
    final contentW = LayoutBreakpoints.contentWidth(width, padding);
    final columns = LayoutBreakpoints.isCompact(width) ? 1 : 2;
    final cardWidth = (contentW - 16 * (columns - 1)) / columns;

    final cards = [
      ContactCard(
        width: cardWidth,
        icon: Icons.mail_outline_rounded,
        title: 'Email',
        value: PortfolioData.email,
        onTap: () => openLink('mailto:${PortfolioData.email}'),
      ),
      ContactCard(
        width: cardWidth,
        icon: Icons.work_outline_rounded,
        title: 'LinkedIn',
        value: 'Connect on LinkedIn',
        onTap: () => openLink(PortfolioData.linkedin),
      ),
      ContactCard(
        width: cardWidth,
        icon: Icons.phone_outlined,
        title: 'Phone',
        value: PortfolioData.phone,
        onTap: () => openLink('tel:${PortfolioData.phone.replaceAll(' ', '')}'),
      ),
      ContactCard(
        width: cardWidth,
        icon: Icons.location_on_outlined,
        title: 'Location',
        value: '${PortfolioData.location} · open to remote',
      ),
    ];

    final compact = LayoutBreakpoints.isCompact(width);

    final cta = SpinningBorder(
      fill: const Color(0xFF0D1224),
      child: Stack(
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppTheme.radiusLg),
                gradient: RadialGradient(
                  center: const Alignment(0, -1.2),
                  radius: 1.2,
                  colors: [
                    AppTheme.primary.withValues(alpha: 0.28),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: compact ? 14 : 56,
              vertical: compact ? 36 : 60,
            ),
            child: Column(
              children: [
                Text(
                  'GOT A FLUTTER ROLE?',
                  style: AppTheme.mono(
                    const TextStyle(
                      fontSize: 13,
                      letterSpacing: 3,
                      color: AppTheme.secondary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                ShimmerText(
                  text: "Let's build your next app together.",
                  textAlign: TextAlign.center,
                  style: AppTheme.displayLarge.copyWith(
                    fontSize: compact ? 32 : 52,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 16),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: Text(
                    "I'm open to remote roles or Chennai, and I usually "
                    'reply within a day.',
                    textAlign: TextAlign.center,
                    style: AppTheme.body.copyWith(fontSize: 16.5),
                  ),
                ),
                const SizedBox(height: 30),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    PrimaryButton(
                      label: 'Email me',
                      icon: Icons.send_rounded,
                      onTap: () => openLink('mailto:${PortfolioData.email}'),
                    ),
                    SecondaryButton(
                      label: 'Download resume',
                      icon: Icons.download_rounded,
                      onTap: openResume,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );

    return Padding(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Reveal(
            child: SectionHeader(
              eyebrow: '04',
              title: 'Contact',
              subtitle: 'Hiring for a Flutter role? I reply within a day.',
            ),
          ),
          const SizedBox(height: 32),
          Reveal(delayMs: 80, child: VisibleTicker(child: cta)),
          const SizedBox(height: 24),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              for (final (i, card) in cards.indexed)
                Reveal(delayMs: 60 * (i + 1), child: card),
            ],
          ),
        ],
      ),
    );
  }
}
