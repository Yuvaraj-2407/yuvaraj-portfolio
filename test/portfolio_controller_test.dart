import 'package:about/data/portfolio_data.dart';
import 'package:about/features/portfolio/portfolio_controller.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late PortfolioController controller;
  var notifications = 0;

  setUp(() {
    controller = PortfolioController();
    notifications = 0;
    controller.addListener(() => notifications++);
  });

  tearDown(() => controller.dispose());

  test('starts on Home with every project visible', () {
    expect(controller.navIndex, 0);
    expect(controller.filter, PortfolioData.allFilter);
    expect(controller.visibleProjects, PortfolioData.projects);
  });

  test('filters are All followed by each company once, in order', () {
    expect(controller.filters.first, 'All');
    expect(controller.filters.toSet().length, controller.filters.length);
    expect(controller.filters, contains('Personal'));
  });

  test('selecting a filter shows only that group', () {
    controller.selectFilter('Personal');

    expect(controller.filter, 'Personal');
    expect(controller.visibleProjects, isNotEmpty);
    expect(
      controller.visibleProjects.every((p) => p.company == 'Personal'),
      isTrue,
    );
    expect(notifications, 1);
  });

  test('ignores unknown or repeated filters', () {
    controller
      ..selectFilter('Does not exist')
      ..selectFilter('All');

    expect(controller.filter, 'All');
    expect(notifications, 0);
  });

  test('section selection is bounded and only notifies on change', () {
    controller
      ..selectSection(3)
      ..selectSection(3)
      ..selectSection(99)
      ..selectSection(-1);

    expect(controller.navIndex, 3);
    expect(notifications, 1);
  });
}
