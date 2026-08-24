import 'package:flutter/material.dart';
import 'package:shortlink/core/di/dependencies.dart';
import 'package:shortlink/pages/shorten_link/view/shorten_link_page.dart';
import 'package:shortlink/ui/theme/sl_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Dependencies.registerInstances();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shorten Link',
      theme: SlTheme.dark,
      home: const ShortenLinkPage(),
    );
  }
}
