import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/portfolio_data.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 48),
      child: Column(
        children: [
          const Divider(color: AppTheme.border, height: 1),
          const SizedBox(height: 24),
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 6,
            children: [
              Text(
                '© ${DateTime.now().year} ${PortfolioData.name} · Designed & built with',
                style: AppTheme.label,
                textAlign: TextAlign.center,
              ),
              const Icon(
                Icons.favorite_rounded,
                size: 14,
                color: AppTheme.tertiary,
              ),
              Text('in Flutter', style: AppTheme.label),
            ],
          ),
        ],
      ),
    );
  }
}
