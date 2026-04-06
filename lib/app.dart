import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'presentation/sandbox_screen.dart';

class HuntayApp extends StatelessWidget {
  const HuntayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Huntay',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const SandboxScreen(),
    );
  }
}
