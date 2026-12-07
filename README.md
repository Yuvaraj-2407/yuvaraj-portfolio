# Yuvaraj S · Flutter Developer Portfolio

**Live:** https://yuvaraj-2407.github.io/yuvaraj-portfolio/
· [Resume (PDF)](web/Yuvaraj_S_Flutter_Developer_Resume.pdf)
· [LinkedIn](https://www.linkedin.com/in/yuvaraj-flutter/)

A responsive portfolio built with Flutter Web: projects with short case
studies, experience, and contact, deployed to GitHub Pages by GitHub Actions
after tests pass.

<!-- TODO(yuvaraj): add docs/desktop.png and docs/mobile.png screenshots -->

## Highlights

- **Feature-first structure.** Content, models, UI state and widgets are
  separate; no file in `lib/` is over about 200 lines (apart from the content file).
- **Testable state.** Scroll-spy and project filtering live in
  `PortfolioController` (a `ChangeNotifier`) with unit tests.
- **Layout tests at 3 widths.** Every section is rendered at 390, 800 and
  1440 px, so layout overflows fail CI.
- **Readable without Flutter.** `web/index.html` holds a plain-HTML version of
  the page, so search engines, link previews and slow phones see real content
  before the Flutter app loads.
- **Accessible.** Respects the OS "reduce motion" setting, and buttons and
  links have screen-reader labels and pointer cursors.

## Structure

```
lib/
├── main.dart
├── app.dart                         MaterialApp + theme
├── core/
│   ├── theme/                       colors, text styles, breakpoints
│   └── utils/                       links, reduced-motion helpers
├── data/portfolio_data.dart         all site content
├── models/                          Project, CaseStudy, Experience, ...
├── features/portfolio/
│   ├── portfolio_page.dart          scrolling + scroll-spy
│   ├── portfolio_controller.dart    nav + filter state
│   ├── sections/                    hero, about, projects, experience, contact
│   └── widgets/                     cards, nav bar, case-study dialog, ...
└── shared/widgets/                  glow card, gradient text, reveal, background
test/
├── portfolio_controller_test.dart
├── portfolio_data_test.dart
└── layout_test.dart                 every section at 3 screen widths
```

## Run

```bash
flutter pub get
flutter run -d chrome
flutter test
```

## Update content

Everything on the page comes from `lib/data/portfolio_data.dart`. To show a
store link or screenshots on a project, set `playStoreUrl`, `appStoreUrl` or
`screenshots` (asset paths under `assets/images/`). To replace the resume,
overwrite `web/Yuvaraj_S_Flutter_Developer_Resume.pdf`. If you change the
headline facts, also update the plain-HTML version in `web/index.html`.

## Deploy

Pushing to `main` runs `flutter analyze` and `flutter test`, then builds and
deploys to GitHub Pages. Pull requests run the checks only. The base href
comes from the repository name, so a renamed or moved repo still works (update
`siteUrl` in `portfolio_data.dart` and the URLs in `web/index.html`).
