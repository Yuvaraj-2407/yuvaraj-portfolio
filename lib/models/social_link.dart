import 'package:flutter/widgets.dart';

@immutable
class SocialLink {
  const SocialLink({required this.name, required this.icon, required this.url});

  final String name;
  final IconData icon;
  final String url;
}
