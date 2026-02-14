import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/empty_state.dart';

class AssistantScreen extends StatelessWidget {
  const AssistantScreen({super.key});

  static const bool _hasMessages = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          children: [
            Text('المساعد الأكاديمي'),
            SizedBox(height: 2),
            Text('مساعد هندسة معلوماتية', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400)),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: _hasMessages
                ? ListView(
                    padding: const EdgeInsets.all(16),
                    children: const [
                      _MessageBubble(
                        message: 'مرحباً، كيف يمكنني ترتيب خطة دراسة لمادة البرمجة هذا الأسبوع؟',
                        isStudent: true,
                      ),
                      _MessageBubble(
                        message:
                            'مرحباً! يمكننا تقسيم الدراسة إلى 4 جلسات قصيرة: مفاهيم أساسية، حل تمارين، مراجعة محاضرة، وتقييم ذاتي قبل العملي.',
                        isStudent: false,
                      ),
                    ],
                  )
                : const EmptyState(
                    icon: Icons.chat_bubble_outline_rounded,
                    title: 'لا توجد محادثات بعد',
                    subtitle: 'ابدأ بإرسال سؤال أكاديمي ليبدأ المساعد بمساعدتك.',
                  ),
          ),
          const _ChatInput(),
        ],
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({required this.message, required this.isStudent});

  final String message;
  final bool isStudent;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isStudent ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: isStudent ? AppColors.studentBubble : AppColors.assistantBubble,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(message, style: Theme.of(context).textTheme.bodyMedium),
      ),
    );
  }
}

class _ChatInput extends StatelessWidget {
  const _ChatInput();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
      child: Row(
        children: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.attach_file_rounded, color: AppColors.textHint),
          ),
          const Expanded(
            child: TextField(
              decoration: InputDecoration(hintText: 'اكتب رسالتك الأكاديمية...'),
            ),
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
    );
  }
}
