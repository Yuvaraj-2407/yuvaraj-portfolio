import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../data/portfolio_data.dart';

/// Round profile photo inside a gradient ring with a soft glow.
class ProfilePhoto extends StatelessWidget {
  const ProfilePhoto({super.key, this.size = 120, this.ring = 3});

  final double size;
  final double ring;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(ring),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: AppTheme.brandGradient,
        boxShadow: [
          BoxShadow(
            color: AppTheme.primary.withValues(alpha: 0.35),
            blurRadius: size * 0.3,
          ),
        ],
      ),
      child: Container(
        padding: EdgeInsets.all(ring),
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: AppTheme.background,
        ),
        child: ClipOval(
          child: Image.asset(
            PortfolioData.photo,
            fit: BoxFit.cover,
            semanticLabel: 'Photo of ${PortfolioData.name}',
            cacheWidth: (size * 2).round(),
          ),
        ),
      ),
    );
  }
}
