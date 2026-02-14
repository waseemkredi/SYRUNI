import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/primary_button.dart';
import 'login_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              Center(
                child: CircleAvatar(
                  radius: 42,
                  backgroundColor: AppColors.assistantBubble,
                  child: Icon(
                    Icons.school_rounded,
                    color: AppColors.primaryBlue,
                    size: 40,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text('مساعد الطالب الأكاديمي', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 10),
              Text(
                'تطبيق جامعي ذكي لطلاب جامعة دمشق يساعدك في الدراسة اليومية، تنظيم المحاضرات، والتواصل الأكاديمي.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const Spacer(),
              PrimaryButton(
                label: 'ابدأ الآن',
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
