import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/primary_button.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الملف الشخصي')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Stack(
                    children: [
                      const CircleAvatar(
                        radius: 40,
                        backgroundColor: AppColors.assistantBubble,
                        child: Icon(Icons.person_rounded, size: 42, color: AppColors.primaryBlue),
                      ),
                      Positioned(
                        left: 0,
                        bottom: 0,
                        child: CircleAvatar(
                          radius: 14,
                          backgroundColor: AppColors.softGreen,
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            onPressed: () {},
                            icon: const Icon(Icons.camera_alt_rounded, size: 14, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text('أحمد محمد علي', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 4),
                  Text('الهندسة المعلوماتية • السنة الثالثة', style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          const AppTextField(label: 'تعديل الاسم', hint: 'أدخل الاسم الجديد', prefixIcon: Icons.edit_outlined),
          const SizedBox(height: 12),
          const AppTextField(
            label: 'تغيير كلمة المرور',
            hint: '••••••••',
            obscureText: true,
            prefixIcon: Icons.lock_reset_outlined,
          ),
          const SizedBox(height: 20),
          PrimaryButton(label: 'حفظ التعديلات', onPressed: () {}),
        ],
      ),
    );
  }
}
