import 'package:flutter/foundation.dart';

@immutable
class SkillCategory {
  const SkillCategory({required this.title, required this.skills});

  final String title;
  final List<String> skills;
}
