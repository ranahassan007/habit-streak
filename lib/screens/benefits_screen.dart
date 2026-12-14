import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class BenefitsScreen extends StatelessWidget {
  const BenefitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Benefits')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: const [
          _Benefit(
            icon: Icons.storage_outlined,
            title: 'Real SQLite CRUD',
            body:
                'Create, read, update, and delete habits on device — the same pattern many production apps use.',
          ),
          _Benefit(
            icon: Icons.local_fire_department_outlined,
            title: 'Streak motivation',
            body:
                'Consecutive-day logic makes progress visible. Missing a day resets the counter.',
          ),
          _Benefit(
            icon: Icons.edit_note_outlined,
            title: 'Forms & list UX',
            body:
                'Text fields, checkboxes, dialogs, swipe-to-delete, and menus — everyday Flutter UI skills.',
          ),
          _Benefit(
            icon: Icons.privacy_tip_outlined,
            title: 'Private by default',
            body:
                'No account and no cloud. Your habit data stays in a local database file.',
          ),
          _Benefit(
            icon: Icons.tune,
            title: 'Settings that stick',
            body:
                'Preferences via SharedPreferences — sort order, archive visibility, delete confirm.',
          ),
        ],
      ),
    );
  }
}

class _Benefit extends StatelessWidget {
  const _Benefit({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: HabitColors.teal, size: 28),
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
