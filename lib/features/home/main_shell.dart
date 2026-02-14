import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../assistant/assistant_screen.dart';
import '../profile/profile_screen.dart';
import '../schedule/schedule_screen.dart';
import '../study_group/study_group_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    AssistantScreen(),
    StudyGroupScreen(),
    ScheduleScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: KeyedSubtree(
          key: ValueKey(_currentIndex),
          child: _pages[_currentIndex],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (value) => setState(() => _currentIndex = value),
        selectedItemColor: AppColors.primaryBlue,
        unselectedItemColor: AppColors.textHint,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.psychology_alt_rounded), label: 'المساعد'),
          BottomNavigationBarItem(icon: Icon(Icons.groups_rounded), label: 'المجموعة'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month_rounded), label: 'الجدول'),
          BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'الملف الشخصي'),
        ],
      ),
    );
  }
}
