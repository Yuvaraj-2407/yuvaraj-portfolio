import 'package:flutter/foundation.dart';

@immutable
class Experience {
  const Experience({
    required this.company,
    required this.role,
    required this.duration,
    required this.description,
    required this.highlights,
  });

  final String company;
  final String role;
  final String duration;
  final String description;
  final List<String> highlights;
}
