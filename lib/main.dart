import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';

import 'app.dart';

void main() {
  // Check visibility often so sections reveal as soon as they scroll in,
  // instead of up to half a second late.
  VisibilityDetectorController.instance.updateInterval = const Duration(
    milliseconds: 60,
  );
  runApp(const PortfolioApp());
}
