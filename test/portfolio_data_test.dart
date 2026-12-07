import 'package:about/data/portfolio_data.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('headline facts match the resume', () {
    expect(PortfolioData.yearsExperience, greaterThanOrEqualTo(3));
    expect(PortfolioData.storeAppsCount, 7);
    expect(PortfolioData.experiences.first.company, contains('Sennes'));
  });

  test('project names are unique', () {
    final names = PortfolioData.projects.map((p) => p.name).toList();
    expect(names.toSet().length, names.length);
  });

  test('every link is an absolute https or mailto URL', () {
    final urls = [
      PortfolioData.github,
      PortfolioData.linkedin,
      PortfolioData.siteUrl,
      for (final l in PortfolioData.socialLinks) l.url,
      for (final p in PortfolioData.projects)
        ...[p.repoUrl, p.playStoreUrl, p.appStoreUrl, p.liveUrl]
            .whereType<String>(),
    ];
    for (final url in urls) {
      final uri = Uri.parse(url);
      expect(['https', 'mailto'], contains(uri.scheme), reason: url);
    }
  });

  test('the main projects have case studies', () {
    for (final name in ['SkyPeople', 'Vequik', 'SkyKart CMS', 'Sky Paper']) {
      final project = PortfolioData.projects.firstWhere((p) => p.name == name);
      expect(project.caseStudy, isNotNull, reason: name);
    }
  });
}
