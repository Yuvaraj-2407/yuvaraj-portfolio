import 'package:flutter/material.dart';

import '../../../core/theme/layout.dart';

/// Multi-column wrap that sizes children by available width, so cards can
/// grow to fit their content instead of using a fixed aspect ratio.
class ResponsiveWrap extends StatelessWidget {
  const ResponsiveWrap({
    super.key,
    required this.width,
    required this.children,
    this.spacing = 16,
  });

  final double width;
  final List<Widget> children;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    final columns = LayoutBreakpoints.gridColumns(width);
    final itemWidth = columns == 1
        ? width
        : (width - spacing * (columns - 1)) / columns;

    return Wrap(
      spacing: spacing,
      runSpacing: spacing,
      children: [
        for (final child in children) SizedBox(width: itemWidth, child: child),
      ],
    );
  }
}
