import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/empty_state.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  static const bool _hasSchedule = true;

  @override
  Widget build(BuildContext context) {
    const days = ['الخميس', 'الأربعاء', 'الثلاثاء', 'الاثنين', 'الأحد'];
    const lectures = {
      'الأحد': [
        ('برمجة 2', '9:00 - 10:30'),
        ('رياضيات متقطعة', '11:00 - 12:30'),
      ],
      'الاثنين': [
        ('معمارية الحاسوب', '10:00 - 11:30'),
      ],
      'الثلاثاء': [
        ('قواعد البيانات', '9:00 - 10:30'),
      ],
      'الأربعاء': [
        ('شبكات الحاسوب', '12:00 - 1:30'),
      ],
      'الخميس': [
        ('تحليل عددي', '8:30 - 10:00'),
      ],
    };

    return Scaffold(
      appBar: AppBar(title: const Text('الجدول الأسبوعي')),
      body: _hasSchedule
          ? ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: days.length,
              itemBuilder: (context, index) {
                final day = days[index];
                final items = lectures[day] ?? [];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(day, style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: 10),
                        ...items.map(
                          (lecture) => Container(
                            margin: const EdgeInsets.only(bottom: 8),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.mainBackground,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(lecture.$1, style: Theme.of(context).textTheme.titleMedium),
                                Text(lecture.$2, style: Theme.of(context).textTheme.bodySmall),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            )
          : const EmptyState(
              icon: Icons.calendar_today_outlined,
              title: 'لا يوجد جدول حالياً',
              subtitle: 'سيظهر هنا جدول المحاضرات الأسبوعي الخاص بك.',
            ),
    );
  }
}
