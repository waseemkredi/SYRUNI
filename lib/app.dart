import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/auth/welcome_screen.dart';

class SyRuniApp extends StatelessWidget {
  const SyRuniApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'مساعد الطالب الأكاديمي',
      theme: AppTheme.light,
      locale: const Locale('ar'),
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: const WelcomeScreen(),
    );
  }
}
