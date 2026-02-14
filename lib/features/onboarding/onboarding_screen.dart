import 'package:flutter/material.dart';

import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/primary_button.dart';
import '../home/main_shell.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final List<String> specializations = const [
    'الهندسة المعلوماتية',
    'الهندسة المدنية',
    'الطب البشري',
    'الصيدلة',
    'الحقوق',
    'الاقتصاد',
  ];

  final List<String> years = const [
    'السنة الأولى',
    'السنة الثانية',
    'السنة الثالثة',
    'السنة الرابعة',
    'السنة الخامسة',
    'السنة السادسة',
  ];

  String? selectedSpecialization;
  String? selectedYear;
  String selectedGender = 'ذكر';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('إعداد الحساب الأكاديمي')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('معلومات الطالب', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text('أدخل معلوماتك ليتم تخصيص المساعد الأكاديمي لك.', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 20),
            const AppTextField(
              label: 'الاسم الكامل',
              hint: 'مثال: أحمد محمد علي',
              prefixIcon: Icons.badge_outlined,
            ),
            const SizedBox(height: 14),
            Text('الاختصاص الجامعي', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: selectedSpecialization,
              hint: const Text('اختر الاختصاص'),
              items: specializations
                  .map((item) => DropdownMenuItem(value: item, child: Text(item)))
                  .toList(),
              onChanged: (value) => setState(() => selectedSpecialization = value),
            ),
            const SizedBox(height: 14),
            Text('السنة الدراسية', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: selectedYear,
              hint: const Text('اختر السنة الدراسية'),
              items: years
                  .map((item) => DropdownMenuItem(value: item, child: Text(item)))
                  .toList(),
              onChanged: (value) => setState(() => selectedYear = value),
            ),
            const SizedBox(height: 14),
            Text('الجنس', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            SegmentedButton<String>(
              showSelectedIcon: false,
              segments: const [
                ButtonSegment(value: 'ذكر', label: Text('ذكر'), icon: Icon(Icons.male_rounded)),
                ButtonSegment(value: 'أنثى', label: Text('أنثى'), icon: Icon(Icons.female_rounded)),
              ],
              selected: {selectedGender},
              onSelectionChanged: (value) => setState(() => selectedGender = value.first),
            ),
            const SizedBox(height: 28),
            PrimaryButton(
              label: 'حفظ ومتابعة',
              onPressed: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const MainShell()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
