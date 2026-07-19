import 'package:flutter/material.dart';

import 'router.dart';
import 'theme.dart';

class AtoTukuApp extends StatelessWidget {
  const AtoTukuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Ato-Tuku(あとつく)',
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      themeMode: ThemeMode.system,
      routerConfig: appRouter,
    );
  }
}
