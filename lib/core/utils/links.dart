import 'package:url_launcher/url_launcher.dart';

import '../../data/portfolio_data.dart';

/// Opens [url] in a new tab (web) or the external app (mobile).
Future<void> openLink(String url) async {
  final uri = Uri.parse(url);
  await launchUrl(uri, mode: LaunchMode.externalApplication);
}

/// Absolute URL of the resume PDF, resolved against the deployed base href.
Uri resumeUri() => Uri.base.resolve(PortfolioData.resumeFile);

Future<void> openResume() => openLink(resumeUri().toString());
