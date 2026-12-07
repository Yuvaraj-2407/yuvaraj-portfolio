import 'package:flutter/material.dart';

import '../models/models.dart';

/// All site content lives here, so updating the portfolio never means
/// touching layout code.
abstract final class PortfolioData {
  // ---------------------------------------------------------------- identity
  static const String name = 'Yuvaraj S';
  static const String role = 'Flutter Developer';
  static const String email = 'yuvaraj133433@gmail.com';
  static const String phone = '+91 89253 18009';
  static const String location = 'Chennai, India';
  static const String availability = 'Open to remote · Chennai';

  // ------------------------------------------------------------------- links
  /// Personal GitHub account shown on the site.
  static const String githubUser = 'yuvaraj133433-tech';
  static const String github = 'https://github.com/$githubUser';

  /// Where this site is deployed. Update if the repo moves accounts
  /// (also update og:url and the canonical link in web/index.html).
  static const String siteUrl =
      'https://yuvaraj-2407.github.io/yuvaraj-portfolio/';

  static const String linkedin = 'https://www.linkedin.com/in/yuvaraj-flutter/';

  /// Profile photo shown in the hero and About section.
  static const String photo = 'assets/images/profile.jpg';

  /// Served from web/, so it resolves relative to the deployed base href.
  static const String resumeFile = 'Yuvaraj_S_Flutter_Developer_Resume.pdf';

  // --------------------------------------------------------------------- bio
  static const String shortBio =
      'I build and ship production Flutter apps for Android and iOS, from '
      'first screen to Play Store and App Store release.';

  static const String bio =
      'Flutter Developer with 3+ years of experience shipping production apps '
      'for Android and iOS, with 7 apps released to the Play Store and App '
      'Store across HR, grocery delivery, logistics and e-signature. I work '
      'with Clean Architecture, BLoC/Cubit, GraphQL and Firebase, and I care '
      'about predictable state, maintainable code and UI that feels fast on '
      'real devices.';

  static const int yearsExperience = 3;
  static const int storeAppsCount = 7;
  static int get projectCount => projects.length;

  // ------------------------------------------------------------------ skills
  static const List<SkillCategory> skillCategories = [
    SkillCategory(
      title: 'Mobile',
      skills: [
        'Flutter',
        'Dart',
        'Android',
        'iOS',
        'Flutter Web',
        'Store releases',
        'Localization (EN/TA/HI/AR)',
      ],
    ),
    SkillCategory(
      title: 'State & architecture',
      skills: [
        'BLoC',
        'Cubit',
        'Provider',
        'GetX',
        'Clean Architecture',
        'GetIt (DI)',
        'MVC',
      ],
    ),
    SkillCategory(
      title: 'APIs & data',
      skills: [
        'GraphQL',
        'REST',
        'JSON',
        'Hive',
        'SQLite/SQL',
        'Secure Storage',
        'WebSocket',
      ],
    ),
    SkillCategory(
      title: 'Firebase',
      skills: ['Authentication', 'FCM', 'Crashlytics', 'Remote Config'],
    ),
    SkillCategory(
      title: 'Integrations',
      skills: [
        'Razorpay',
        'Google Maps',
        'ML Kit',
        'Geolocator',
        'Background location',
        'Biometrics',
        'Deep links',
      ],
    ),
    SkillCategory(
      title: 'Testing & CI/CD',
      skills: [
        'Unit, widget & integration tests',
        'GitHub Actions',
        'Codemagic',
        'Build flavors (Dev/QA/Prod)',
      ],
    ),
    SkillCategory(
      title: 'Also',
      skills: [
        'Node.js',
        'TypeScript',
        'JavaScript',
        'Git',
        'Jira',
        'Agile/Scrum',
        'Android Studio',
        'Xcode',
      ],
    ),
  ];

  /// Short names scrolled in the tech marquee under the hero.
  static const List<String> marqueeTech = [
    'Flutter',
    'Dart',
    'BLoC',
    'GraphQL',
    'Firebase',
    'Clean Architecture',
    'Google Maps',
    'ML Kit',
    'Razorpay',
    'WebSocket',
    'Hive',
    'GitHub Actions',
    'Codemagic',
    'Android',
    'iOS',
  ];

  // ---------------------------------------------------------------- projects
  // Store links checked Dec 2026: every Sennes app is on Google Play;
  // SkyChat and VeQuik are also live on the App Store. Only live listings
  // are linked: add an `appStoreUrl` when another iOS app goes live.
  static const List<Project> projects = [
    Project(
      company: 'Sennes / SpyNxt',
      name: 'SkyPeople',
      subtitle: 'HR & payroll',
      description:
          'Attendance, leave, WFH, approvals, visitors and payroll, with '
          'face verification, geofencing and 4 languages.',
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.skyiro.people',
      logo: 'assets/images/apps/skypeople.png',
      technologies: ['Flutter', 'BLoC', 'GraphQL', 'Firebase', 'ML Kit'],
      icon: Icons.groups_rounded,
      caseStudy: CaseStudy(
        problem:
            'Companies needed attendance that cannot be faked by a friend '
            'checking in for you, plus leave and payroll in one app.',
        built: [
          'Attendance, leave, WFH, approvals, visitor and payroll modules',
          'On-device face verification with ML Kit at check-in',
          'Geofenced check-in and background location tracking',
          'English, Tamil, Hindi and right-to-left Arabic',
        ],
        challenge:
            'Making check-in trustworthy: the face match and the geofence '
            'both have to pass, and both run on the device so check-in still '
            'feels instant on mid-range phones.',
      ),
    ),
    Project(
      company: 'Sennes / SpyNxt',
      name: 'Vequik',
      subtitle: 'Grocery delivery (formerly SkyKart)',
      description:
          'Customer app with OTP login, catalog, cart, wallet, Razorpay and '
          'cash checkout, and live order tracking on Google Maps.',
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.vequik.mobile',
      appStoreUrl:
          'https://apps.apple.com/in/app/vequik-shop-nearby/id6825699252',
      logo: 'assets/images/apps/vequik.png',
      technologies: ['Flutter', 'BLoC', 'GraphQL', 'Google Maps', 'Razorpay'],
      icon: Icons.storefront_rounded,
      caseStudy: CaseStudy(
        problem:
            'A local grocery business needed its own ordering app instead of '
            'depending on third-party marketplaces.',
        built: [
          'OTP authentication, catalog, cart and wishlist',
          'Wallet, Razorpay payments and cash-on-delivery checkout',
          'Live order tracking with the rider on Google Maps',
        ],
        challenge:
            'Keeping cart, wallet and payment state consistent across '
            'retries and app restarts, so a customer is never charged twice '
            'or shown a stale order.',
      ),
    ),
    Project(
      company: 'Sennes / SpyNxt',
      name: 'VeQuik Pilot',
      subtitle: 'Rider / delivery partner app',
      description:
          'Online/offline status, order handling, delivery updates, earnings '
          'and referrals with real-time location.',
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.vequik.rider',
      logo: 'assets/images/apps/vequik_pilot.png',
      technologies: ['Flutter', 'BLoC', 'GraphQL', 'Firebase', 'Google Maps'],
      icon: Icons.two_wheeler_rounded,
      caseStudy: CaseStudy(
        problem:
            'Riders needed one app to go online, accept orders and share '
            'their location with customers.',
        built: [
          'Availability toggle, order queue and delivery status flow',
          'Earnings and referrals screens',
          'Location permission and background location handling',
        ],
        challenge:
            'Handling Android and iOS location permission rules so tracking '
            'keeps working while the rider is on the road.',
      ),
    ),
    Project(
      company: 'Sennes / SpyNxt',
      name: 'SkyKart CMS',
      subtitle: 'VeQuik · Flutter Web server-driven UI builder',
      description:
          'A page builder to design, preview and publish app home screens as '
          'JSON, so UI changes ship without a store release.',
      logo: 'assets/images/apps/vequik.png',
      technologies: ['Flutter Web', 'Server-driven UI', 'JSON'],
      icon: Icons.dashboard_customize_rounded,
      caseStudy: CaseStudy(
        problem:
            'Every banner or layout change on the app home screen needed a new '
            'Play Store and App Store release.',
        built: [
          'Drag-and-configure page builder in Flutter Web',
          'Live preview that renders exactly like the mobile app',
          'JSON schema shared by the CMS and the mobile renderer',
        ],
        challenge:
            'Designing one JSON schema that is flexible enough for the '
            'business team but still renders safely on old app versions.',
      ),
    ),
    Project(
      company: 'Sennes / SpyNxt',
      name: 'Sky Paper',
      subtitle: 'PDF e-signature',
      description:
          'Upload PDFs, place signature fields, add recipients, use '
          'templates and drafts, with biometric lock and deep links.',
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.skyiro.paper',
      logo: 'assets/images/apps/skypaper.png',
      technologies: ['Flutter', 'BLoC', 'PDF', 'Biometrics', 'Deep links'],
      icon: Icons.draw_rounded,
      caseStudy: CaseStudy(
        problem:
            'Teams needed to send documents for signature from their phone.',
        built: [
          'PDF upload and signature-field placement',
          'Multi-recipient signing, templates and drafts',
          'Biometric lock, deep links into documents, Dev/QA/Prod flavors',
        ],
        challenge:
            'Placing signature fields accurately on PDF pages across '
            'different screen sizes and zoom levels.',
      ),
    ),
    Project(
      company: 'Sennes / SpyNxt',
      name: 'SkyAuth',
      subtitle: 'Skyiro Authenticator · shared sign-in',
      description:
          'One sign-in app and module reused across every Sky app: sessions, '
          'secure token storage and biometric login.',
      playStoreUrl: 'https://play.google.com/store/apps/details?id=com.skyiro.authenticator',
      logo: 'assets/images/apps/skyauth.png',
      technologies: [
        'Flutter',
        'Firebase Auth',
        'Secure Storage',
        'Biometrics',
        'Deep links',
      ],
      icon: Icons.verified_user_rounded,
      caseStudy: CaseStudy(
        problem:
            'Each Sky app had its own login, so users signed in again and '
            'again and every app handled tokens slightly differently.',
        built: [
          'A single sign-in flow shared by all Sky apps',
          'Session handling with tokens kept in secure storage',
          'Biometric login for returning users',
          'Hand-off back into the calling app after sign-in',
        ],
        challenge:
            'Keeping sessions secure and in sync across several apps, so a '
            'sign-out or expired token is handled the same way everywhere.',
      ),
    ),
    Project(
      company: 'Sennes / SpyNxt',
      name: 'SkyChat',
      subtitle: 'Real-time chat client app',
      description:
          'Messaging client with real-time delivery over WebSocket, media '
          'sharing and push notifications.',
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.skyiro.chat',
      appStoreUrl:
          'https://apps.apple.com/in/app/skychat-team-chat/id6827887414',
      logo: 'assets/images/apps/skychat.png',
      technologies: ['Flutter', 'WebSocket', 'BLoC', 'Firebase', 'FCM'],
      icon: Icons.forum_rounded,
      caseStudy: CaseStudy(
        problem:
            'Teams using the Sky apps needed to talk to each other inside the '
            'product instead of switching to another chat app.',
        built: [
          'One-to-one and group conversations with real-time delivery',
          'WebSocket connection with reconnect handling',
          'Media messages and chat history',
          'Push notifications with FCM when the app is closed',
        ],
        challenge:
            'Keeping messages in order and never losing one when the '
            'connection drops and comes back on a mobile network.',
      ),
    ),
    Project(
      company: 'Sennes / SpyNxt',
      name: 'Vequik Business',
      subtitle: 'Store owner & operations app',
      description:
          'Business app for the Vequik platform: catalog, stock, staff, '
          'orders and day-to-day delivery operations.',
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.vequik.business',
      logo: 'assets/images/apps/vequik_business.png',
      technologies: ['Flutter', 'BLoC', 'GraphQL', 'SQLite'],
      icon: Icons.business_center_rounded,
      caseStudy: CaseStudy(
        problem:
            'Store owners on Vequik needed one place to manage products, '
            'stock, staff and incoming orders from their phone.',
        built: [
          'Catalog and stock management',
          'Incoming order queue and order status updates',
          'Staff management and workflows',
          'Works alongside the Vequik customer and rider apps',
        ],
        challenge:
            'Keeping stock and order status consistent between the business, '
            'customer and rider apps as orders move through each stage.',
      ),
    ),
    Project(
      company: 'Navin Electricals',
      name: 'Billing & POS',
      subtitle: 'Sales & invoicing',
      description:
          'Replaced paper billing: product catalog, orders, PDF invoices and '
          'staff sales flows.',
      technologies: ['Flutter', 'SQLite', 'PDF'],
      icon: Icons.receipt_long_rounded,
    ),
    Project(
      company: 'Navin Electricals',
      name: 'Inventory & Stock',
      subtitle: 'QR-based stock tracking',
      description:
          'Stock management, product catalog and QR-code inventory tracking '
          'for the shop floor.',
      technologies: ['Flutter', 'QR', 'SQLite'],
      icon: Icons.inventory_2_rounded,
    ),
    Project(
      company: 'TMI Inputs',
      name: 'Smart PT',
      subtitle: 'Training & attendance',
      description: 'Internal app for trainee attendance, tasks and progress.',
      technologies: ['Flutter', 'REST'],
      icon: Icons.school_rounded,
    ),
    Project(
      company: 'TMI Inputs',
      name: 'SIGMA',
      subtitle: 'Mentor feedback',
      description:
          'Mentor feedback, task visibility and progress reporting for '
          'trainees.',
      technologies: ['Flutter', 'REST'],
      icon: Icons.insights_rounded,
    ),
    Project(
      company: 'Personal',
      name: 'SpendRivo',
      subtitle: 'Personal finance app',
      description:
          'Offline-first spending, passbook and AutoPay tracker with budgets, '
          'PDF export, an encrypted local ledger and biometric lock.',
      technologies: [
        'Flutter',
        'BLoC',
        'Clean Architecture',
        'Hive',
        'Firebase',
        'go_router',
      ],
      icon: Icons.account_balance_wallet_rounded,
      logo: 'assets/images/apps/spendrivo.png',
      inDevelopment: true,
      caseStudy: CaseStudy(
        problem:
            'People lose track of where their money goes and which AutoPay '
            'mandates keep charging them each month.',
        built: [
          'Spending overview, merchant insights, trends and budgets',
          'Transaction passbook with CSV/statement import and PDF export',
          'AutoPay tracking with due-date reminders',
          'Encrypted Hive ledger with the key in secure storage, plus a '
              'biometric lock',
          'English, Tamil, Hindi and right-to-left Arabic, light/dark themes',
        ],
        challenge:
            'Keeping financial data private and safe: everything stays on the '
            'device, encrypted, and a failed or interrupted save never wipes '
            'the existing ledger.',
      ),
    ),
  ];

  /// Filter tab that shows every project.
  static const String allFilter = 'All';

  // -------------------------------------------------------------- experience
  static const List<Experience> experiences = [
    Experience(
      company: 'Sennes Technology Solutions (SpyNxt products)',
      role: 'Flutter Developer',
      duration: 'Jun 2025 – Present',
      description:
          'Building and shipping the SpyNxt app family on a shared Clean '
          'Architecture, BLoC, GraphQL and GetIt codebase.',
      highlights: [
        'SkyPeople HR app with face verification and geofencing',
        'Vequik grocery and rider apps with Razorpay and live tracking',
        'Flutter Web server-driven UI builder that removed store releases '
            'for home-screen changes',
        'Shared auth and chat modules, FCM, Crashlytics, Remote Config',
      ],
    ),
    Experience(
      company: 'Navin Electricals',
      role: 'Application Developer (Flutter)',
      duration: 'Jun 2024 – May 2025',
      description:
          'Built Flutter billing and inventory apps that replaced the '
          "company's paper-based processes.",
      highlights: [
        'Billing/POS with PDF invoicing',
        'QR-based stock tracking with local SQLite storage',
      ],
    ),
    Experience(
      company: 'TMI Inputs Pvt Ltd',
      role: 'Project Trainee (Flutter)',
      duration: 'Sep 2023 – Jun 2024',
      description:
          'Built internal Flutter apps and reporting dashboards for '
          'trainee programs.',
      highlights: [
        'Smart PT: attendance and task tracking',
        'SIGMA: mentor feedback and progress reports',
      ],
    ),
  ];

  static const List<Education> education = [
    Education(
      institution: 'Greens Technology, Chennai',
      degree: 'Flutter App Development Certification',
      duration: 'Aug 2023',
    ),
    Education(
      institution: 'SRM Institute of Science and Technology',
      degree: 'B.Sc. Agriculture',
      duration: '2019 – 2023',
      score: 'CGPA 7.91',
    ),
  ];

  static const List<SocialLink> socialLinks = [
    SocialLink(name: 'GitHub', icon: Icons.code_rounded, url: github),
    SocialLink(
      name: 'LinkedIn',
      icon: Icons.work_outline_rounded,
      url: linkedin,
    ),
    SocialLink(
      name: 'Email',
      icon: Icons.mail_outline_rounded,
      url: 'mailto:$email',
    ),
  ];
}
