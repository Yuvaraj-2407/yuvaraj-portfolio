import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/motion.dart';
import '../../../data/portfolio_data.dart';

/// Editor-style card with a little Dart class describing me.
class CodeCard extends StatelessWidget {
  const CodeCard({super.key});

  static const _kw = Color(0xFFC792EA);
  static const _type = Color(0xFF82AAFF);
  static const _str = Color(0xFFC3E88D);
  static const _plain = Color(0xFFD6DEEB);
  static const _dim = Color(0xFF637777);
  static const _fn = Color(0xFFFFCB6B);

  @override
  Widget build(BuildContext context) {
    TextSpan s(String t, Color c) => TextSpan(
      text: t,
      style: TextStyle(color: c),
    );

    final lines = <List<TextSpan>>[
      [s('// about_me.dart', _dim)],
      [
        s('class ', _kw),
        s('Yuvaraj ', _type),
        s('extends ', _kw),
        s('Developer', _type),
        s(' {', _plain),
      ],
      [
        s('  final ', _kw),
        s('role', _plain),
        s(' = ', _plain),
        s("'${PortfolioData.role}'", _str),
        s(';', _plain),
      ],
      [
        s('  final ', _kw),
        s('based', _plain),
        s(' = ', _plain),
        s("'${PortfolioData.location}'", _str),
        s(';', _plain),
      ],
      [
        s('  final ', _kw),
        s('stack', _plain),
        s(' = [', _plain),
        s("'Flutter'", _str),
        s(', ', _plain),
        s("'BLoC'", _str),
        s(', ', _plain),
        s("'GraphQL'", _str),
        s('];', _plain),
      ],
      [
        s('  final ', _kw),
        s('shipped', _plain),
        s(' = ', _plain),
        s('${PortfolioData.storeAppsCount}', _fn),
        s(';  ', _plain),
        s('// store apps', _dim),
      ],
      [
        s('  final ', _kw),
        s('openTo', _plain),
        s(' = ', _plain),
        s("'Remote · Chennai'", _str),
        s(';', _plain),
      ],
      [],
      [s('  @override', _type)],
      [
        s('  Future', _type),
        s('<', _plain),
        s('App', _type),
        s('> ', _plain),
        s('build', _fn),
        s('(', _plain),
        s('Idea ', _type),
        s('idea', _plain),
        s(') =>', _plain),
      ],
      [
        s('      ', _plain),
        s('ship', _fn),
        s('(idea, quality: ', _plain),
        s('Quality', _type),
        s('.high);', _plain),
      ],
      [s('}', _plain)],
    ];

    Widget caret = Container(width: 8, height: 16, color: AppTheme.secondary);
    if (!reduceMotion(context)) {
      caret = caret
          .animate(onPlay: (c) => c.repeat(reverse: true))
          .fadeOut(duration: 600.ms);
    }

    final mono = AppTheme.mono(const TextStyle(fontSize: 13.5, height: 1.75));

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0B1022).withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        border: Border.all(color: AppTheme.border),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primary.withValues(alpha: 0.18),
            blurRadius: 50,
            offset: const Offset(0, 20),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
            child: Row(
              children: [
                for (final c in const [
                  Color(0xFFFF5F57),
                  Color(0xFFFEBC2E),
                  Color(0xFF28C840),
                ])
                  Container(
                    width: 11,
                    height: 11,
                    margin: const EdgeInsets.only(right: 7),
                    decoration: BoxDecoration(color: c, shape: BoxShape.circle),
                  ),
                const SizedBox(width: 8),
                Text(
                  'about_me.dart',
                  style: AppTheme.label.copyWith(fontSize: 12),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: AppTheme.border),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 14, 20, 18),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (var i = 0; i < lines.length; i++)
                      Text('${i + 1}', style: mono.copyWith(color: _dim)),
                  ],
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final (i, l) in lines.indexed)
                      Row(
                        children: [
                          Text.rich(TextSpan(children: l), style: mono),
                          if (i == lines.length - 1) ...[
                            const SizedBox(width: 4),
                            caret,
                          ],
                        ],
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
