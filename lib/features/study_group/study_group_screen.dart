import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/empty_state.dart';

class StudyGroupScreen extends StatelessWidget {
  const StudyGroupScreen({super.key});

  static const bool _hasGroupMessages = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('مجموعة الدراسة')),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Text('هندسة معلوماتية • السنة الثالثة', style: TextStyle(fontWeight: FontWeight.w700)),
          ),
          Expanded(
            child: _hasGroupMessages
                ? ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: const [
                      _GroupMessage(name: 'سارة', message: 'تم رفع ملخص محاضرة قواعد البيانات ✅', time: '10:30 ص'),
                      _GroupMessage(name: 'محمد', message: 'من لديه حل ورقة التمارين الثانية؟', time: '11:05 ص'),
                    ],
                  )
                : const EmptyState(
                    icon: Icons.groups_outlined,
                    title: 'لا توجد رسائل في المجموعة',
                    subtitle: 'ستظهر هنا النقاشات الأكاديمية الخاصة بنفس الاختصاص والسنة.',
                  ),
          ),
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
            child: Row(
              children: [
                IconButton(onPressed: () {}, icon: const Icon(Icons.attach_file_rounded)),
                const Expanded(
                  child: TextField(decoration: InputDecoration(hintText: 'اكتب رسالة للمجموعة...')),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  backgroundColor: AppColors.primaryBlue,
                  child: IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.send_rounded, color: Colors.white, size: 18),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GroupMessage extends StatelessWidget {
  const _GroupMessage({required this.name, required this.message, required this.time});

  final String name;
  final String message;
  final String time;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(name, style: Theme.of(context).textTheme.titleMedium),
                Text(time, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
            const SizedBox(height: 8),
            Text(message, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
