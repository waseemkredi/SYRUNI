import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/primary_button.dart';
import '../onboarding/onboarding_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تسجيل الدخول')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('مرحباً بعودتك', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text('سجّل دخولك لمتابعة خطتك الدراسية اليومية.', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 28),
            const AppTextField(
              label: 'رقم الموبايل السوري',
              hint: '09XXXXXXXX',
              keyboardType: TextInputType.phone,
              prefixIcon: Icons.phone_android_rounded,
            ),
            const SizedBox(height: 16),
            const AppTextField(
              label: 'رمز التحقق (OTP)',
              hint: 'أدخل رمز التحقق',
              keyboardType: TextInputType.number,
              prefixIcon: Icons.lock_clock_outlined,
            ),
            const SizedBox(height: 20),
            PrimaryButton(
              label: 'تسجيل الدخول',
              onPressed: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const OnboardingScreen()),
                );
              },
            ),
            const SizedBox(height: 12),
            PrimaryButton(
              label: 'تسجيل الدخول عبر Google',
              icon: Icons.account_circle_outlined,
              backgroundColor: AppColors.textPrimary,
              onPressed: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const OnboardingScreen()),
                );
              },
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('ليس لديك حساب؟ '),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const RegisterScreen()),
                    );
                  },
                  child: const Text('إنشاء حساب'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
