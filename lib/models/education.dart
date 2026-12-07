import 'package:flutter/foundation.dart';

@immutable
class Education {
  const Education({
    required this.institution,
    required this.degree,
    required this.duration,
    this.score,
  });

  final String institution;
  final String degree;
  final String duration;
  final String? score;
}
