import 'package:flutter/material.dart';

import 'app/theme/app_theme.dart';
import 'widgets/main_navigation.dart';

class TurniPPApp extends StatelessWidget {
  const TurniPPApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TurniPP',
      theme: AppTheme.lightTheme,
      home: const MainNavigation(),
    );
  }
}