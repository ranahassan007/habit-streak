import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class HowToUseScreen extends StatelessWidget {
  const HowToUseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('How to use')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: const [
          _Step(
            number: '1',
            title: 'Add a habit',
            body:
                'Type a small daily action and tap Add. It is stored in the local SQLite database.',
          ),
          _Step(
            number: '2',
            title: 'Check it off today',
            body:
                'Tap the checkbox when you complete the habit. That day counts toward your streak.',
          ),
          _Step(
            number: '3',
            title: 'Edit or archive',
            body:
                'Use the ⋮ menu to rename, change category, archive, or delete. Swipe left to delete quickly.',
          ),
          _Step(
            number: '4',
            title: 'Watch the streak',
            body:
                'Miss a day and the streak resets. Keep checking consecutive days to grow it.',
          ),
          _Step(
            number: '5',
            title: 'Tune Settings',
            body:
                'Choose default category, sort by streak, show archived habits, or clear the database.',
          ),
        ],
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({
    required this.number,
    required this.title,
    required this.body,
  });

  final String number;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: HabitColors.teal,
            foregroundColor: HabitColors.amber,
            child: Text(
              number,
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: HabitColors.teal,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  body,
                  style: const TextStyle(
                    color: HabitColors.muted,
                    height: 1.45,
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
