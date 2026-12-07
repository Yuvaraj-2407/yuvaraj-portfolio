import 'package:flutter/widgets.dart';

/// A short case study shown when a project card is opened.
@immutable
class CaseStudy {
  const CaseStudy({
    required this.problem,
    required this.built,
    required this.challenge,
    this.result,
  });

  /// The business problem the app solves.
  final String problem;

  /// What I personally built.
  final List<String> built;

  /// The hardest engineering part and how it was solved.
  final String challenge;

  /// A measurable outcome. Leave null until there is a real number.
  final String? result;
}

@immutable
class Project {
  const Project({
    required this.company,
    required this.name,
    required this.subtitle,
    required this.description,
    required this.technologies,
    required this.icon,
    this.caseStudy,
    this.repoUrl,
    this.playStoreUrl,
    this.appStoreUrl,
    this.liveUrl,
    this.screenshots = const [],
    this.logo,
    this.inDevelopment = false,
  });

  /// Filter group, e.g. a company name or 'Personal'.
  final String company;
  final String name;
  final String subtitle;
  final String description;
  final List<String> technologies;
  final IconData icon;
  final CaseStudy? caseStudy;

  final String? repoUrl;
  final String? playStoreUrl;
  final String? appStoreUrl;
  final String? liveUrl;

  /// Asset path of the real app icon, shown instead of [icon] when set.
  final String? logo;

  /// Still being built: shown with an "In development" tag instead of
  /// store links.
  final bool inDevelopment;

  /// Asset paths of phone screenshots. The first one is used on the card.
  final List<String> screenshots;

  bool get hasLinks =>
      repoUrl != null ||
      playStoreUrl != null ||
      appStoreUrl != null ||
      liveUrl != null;
}
