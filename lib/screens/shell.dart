import 'package:flutter/material.dart';

import 'attendance_screen.dart';
import 'exams_screen.dart';
import 'home_screen.dart';
import 'grades_screen.dart';
import 'questions_screen.dart';
import 'students_screen.dart';

class Shell extends StatefulWidget {
  const Shell({super.key});

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int _index = 0;
  final List<int> _history = <int>[];

  void _go(int i) {
    if (i == _index) return;
    setState(() {
      _history.add(_index);
      _index = i;
    });
  }

  /// زر الرجوع: يعود للتبويب السابق ثم للرئيسية، ولا يخرج من التطبيق إلا من الرئيسية.
  void _back() {
    setState(() {
      if (_history.isNotEmpty) {
        _index = _history.removeLast();
      } else {
        _index = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _index == 0,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) _back();
      },
      child: _scaffold(context),
    );
  }

  Widget _scaffold(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: <Widget>[
          HomeScreen(onNavigate: _go),
          const StudentsScreen(),
          const AttendanceScreen(),
          const QuestionsScreen(),
          const ExamsScreen(),
          const GradesScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _go,
        destinations: const <NavigationDestination>[
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'الرئيسية',
          ),
          NavigationDestination(
            icon: Icon(Icons.groups_outlined),
            selectedIcon: Icon(Icons.groups_rounded),
            label: 'الطلاب',
          ),
          NavigationDestination(
            icon: Icon(Icons.fact_check_outlined),
            selectedIcon: Icon(Icons.fact_check_rounded),
            label: 'الحضور',
          ),
          NavigationDestination(
            icon: Icon(Icons.quiz_outlined),
            selectedIcon: Icon(Icons.quiz_rounded),
            label: 'الأسئلة',
          ),
          NavigationDestination(
            icon: Icon(Icons.description_outlined),
            selectedIcon: Icon(Icons.description_rounded),
            label: 'الاختبارات',
          ),
          NavigationDestination(
            icon: Icon(Icons.assessment_outlined),
            selectedIcon: Icon(Icons.assessment_rounded),
            label: 'الدرجات',
          ),
        ],
      ),
    );
  }
}
