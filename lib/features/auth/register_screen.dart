import 'package:flutter/material.dart';

import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/primary_button.dart';
import '../onboarding/onboarding_screen.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('إنشاء حساب')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('بيانات التسجيل', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 20),
            const AppTextField(
              label: 'الاسم الكامل',
              hint: 'أدخل الاسم الثلاثي',
              prefixIcon: Icons.person_outline,
            ),
            const SizedBox(height: 14),
            const AppTextField(
              label: 'رقم الموبايل السوري',
              hint: '09XXXXXXXX',
              keyboardType: TextInputType.phone,
              prefixIcon: Icons.phone_android_outlined,
            ),
            const SizedBox(height: 14),
            const AppTextField(
              label: 'كلمة المرور',
              hint: '••••••••',
              obscureText: true,
              prefixIcon: Icons.lock_outline,
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              label: 'متابعة',
              onPressed: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const OnboardingScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
