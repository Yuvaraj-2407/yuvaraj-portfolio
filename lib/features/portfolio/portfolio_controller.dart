import 'package:flutter/foundation.dart';

import '../../data/portfolio_data.dart';
import '../../models/models.dart';

/// UI state for the portfolio page: which nav section is active and which
/// project filter is selected. Kept out of widgets so it can be unit-tested.
class PortfolioController extends ChangeNotifier {
  PortfolioController({List<Project> projects = PortfolioData.projects})
    : _projects = projects;

  static const List<String> sections = [
    'Home',
    'About',
    'Projects',
    'Experience',
    'Contact',
  ];

  final List<Project> _projects;

  int _navIndex = 0;
  int get navIndex => _navIndex;

  String _filter = PortfolioData.allFilter;
  String get filter => _filter;

  List<String> get filters => [
    PortfolioData.allFilter,
    ...{for (final p in _projects) p.company},
  ];

  List<Project> get visibleProjects => _filter == PortfolioData.allFilter
      ? _projects
      : _projects.where((p) => p.company == _filter).toList();

  void selectSection(int index) {
    if (index < 0 || index >= sections.length || index == _navIndex) return;
    _navIndex = index;
    notifyListeners();
  }

  void selectFilter(String value) {
    if (value == _filter || !filters.contains(value)) return;
    _filter = value;
    notifyListeners();
  }
}
