import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../core/theme/layout.dart';
import '../../core/utils/links.dart';
import '../../core/utils/motion.dart';
import '../../shared/widgets/ambient_background.dart';
import '../../shared/widgets/smooth_wheel_scroll.dart';
import 'portfolio_controller.dart';
import 'sections/about_section.dart';
import 'sections/contact_section.dart';
import 'sections/experience_section.dart';
import 'sections/footer.dart';
import 'sections/hero_section.dart';
import 'sections/projects_section.dart';
import 'sections/tech_marquee.dart';
import 'widgets/nav_bar.dart';

/// Single-page layout. Owns scrolling and scroll-spy; everything else is
/// delegated to section widgets and [PortfolioController].
class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key, this.controller});

  /// Injectable for tests.
  final PortfolioController? controller;

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final _scrollController = ScrollController();
  final _sectionKeys = List.generate(
    PortfolioController.sections.length,
    (_) => GlobalKey(),
  );
  late final PortfolioController _controller =
      widget.controller ?? PortfolioController();

  /// Cursor position for the background spotlight.
  final _pointer = ValueNotifier<Offset?>(null);

  /// Scroll offset in pixels and progress 0..1, for parallax and the
  /// progress bar.
  final _offset = ValueNotifier<double>(0);
  final _progress = ValueNotifier<double>(0);

  /// False once the hero and tech strip are scrolled well out of view, so
  /// their looping animations stop using frames.
  final _heroLive = ValueNotifier<bool>(true);

  /// Distance from the top at which a section counts as "current".
  static const double _spyOffset = 120;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _pointer.dispose();
    _offset.dispose();
    _progress.dispose();
    _heroLive.dispose();
    if (widget.controller == null) _controller.dispose();
    super.dispose();
  }

  void _onScroll() {
    final pos = _scrollController.position;
    _offset.value = pos.pixels;
    _heroLive.value = pos.pixels < pos.viewportDimension * 1.6;
    _progress.value = pos.maxScrollExtent > 0
        ? (pos.pixels / pos.maxScrollExtent).clamp(0.0, 1.0)
        : 0;
    for (var i = _sectionKeys.length - 1; i >= 0; i--) {
      final box = _sectionKeys[i].currentContext?.findRenderObject();
      if (box is! RenderBox || !box.hasSize) continue;
      if (box.localToGlobal(Offset.zero).dy <= _spyOffset) {
        _controller.selectSection(i);
        return;
      }
    }
    _controller.selectSection(0);
  }

  void _goToSection(int index) {
    final ctx = _sectionKeys[index].currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: reduceMotion(context)
            ? Duration.zero
            : const Duration(milliseconds: 550),
        curve: Curves.easeOutCubic,
        alignment: 0.02,
      );
    }
    _controller.selectSection(index);
  }

  Widget _section(int index, Widget child) => SliverToBoxAdapter(
    child: SectionAnchor(
      key: _sectionKeys[index],
      child: PageContent(child: child),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final pad = LayoutBreakpoints.pagePadding(width);

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: MouseRegion(
        onHover: (e) => _pointer.value = e.position,
        onExit: (_) => _pointer.value = null,
        child: ListenableBuilder(
          listenable: _controller,
          builder: (context, _) => Stack(
            children: [
              Positioned.fill(child: AmbientBackground(pointer: _pointer)),
              SmoothWheelScroll(
                controller: _scrollController,
                enabled: !reduceMotion(context),
                child: CustomScrollView(
                  controller: _scrollController,
                  slivers: [
                    _section(
                      0,
                      ValueListenableBuilder<bool>(
                        valueListenable: _heroLive,
                        builder: (_, live, child) =>
                            TickerMode(enabled: live, child: child!),
                        child: HeroSection(
                          width: width,
                          padding: pad,
                          onProjects: () => _goToSection(2),
                        ),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: ValueListenableBuilder<bool>(
                        valueListenable: _heroLive,
                        builder: (_, live, child) =>
                            TickerMode(enabled: live, child: child!),
                        child: const RepaintBoundary(child: TechMarquee()),
                      ),
                    ),
                    _section(1, AboutSection(padding: pad, width: width)),
                    _section(
                      2,
                      ProjectsSection(
                        padding: pad,
                        width: width,
                        filters: _controller.filters,
                        selectedFilter: _controller.filter,
                        projects: _controller.visibleProjects,
                        onFilterChanged: _controller.selectFilter,
                      ),
                    ),
                    _section(3, ExperienceSection(padding: pad, width: width)),
                    _section(4, ContactSection(padding: pad, width: width)),
                    const SliverToBoxAdapter(child: Footer()),
                  ],
                ),
              ),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: NavBar(
                  width: width,
                  selected: _controller.navIndex,
                  labels: PortfolioController.sections,
                  onSelect: _goToSection,
                  onResume: openResume,
                  progress: _progress,
                ),
              ),
              Positioned(
                right: 24,
                bottom: 24,
                child: _BackToTop(
                  progress: _progress,
                  onTap: () => _goToSection(0),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Round button with a progress ring; appears once the page is scrolled.
class _BackToTop extends StatelessWidget {
  const _BackToTop({required this.progress, required this.onTap});

  final ValueListenable<double> progress;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<double>(
      valueListenable: progress,
      builder: (context, p, _) {
        final visible = p > 0.08;
        return IgnorePointer(
          ignoring: !visible,
          child: AnimatedOpacity(
            opacity: visible ? 1 : 0,
            duration: const Duration(milliseconds: 250),
            child: AnimatedScale(
              scale: visible ? 1 : 0.6,
              duration: const Duration(milliseconds: 250),
              child: Tooltip(
                message: 'Back to top',
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: onTap,
                    child: SizedBox(
                      width: 52,
                      height: 52,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppTheme.surfaceElevated,
                              boxShadow: [
                                BoxShadow(
                                  color: AppTheme.primary.withValues(
                                    alpha: 0.4,
                                  ),
                                  blurRadius: 20,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: 52,
                            height: 52,
                            child: CircularProgressIndicator(
                              value: p,
                              strokeWidth: 2.5,
                              color: AppTheme.secondary,
                              backgroundColor: AppTheme.border,
                            ),
                          ),
                          const Icon(
                            Icons.arrow_upward_rounded,
                            color: AppTheme.textPrimary,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
