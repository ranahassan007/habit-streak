import 'package:flutter/material.dart';

import '../database/habit_database.dart';
import '../services/settings_service.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _settings = SettingsService.instance;
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    await _settings.load();
    setState(() => _ready = true);
  }

  Future<void> _persist() async {
    await _settings.save();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Settings saved')),
    );
  }

  Future<void> _clearAll() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear all habits?'),
        content: const Text(
          'This permanently deletes every habit and streak from SQLite.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Clear'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await HabitDatabase.instance.clear();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('All habits cleared')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: !_ready
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
              children: [
                const Text(
                  'HABITS',
                  style: TextStyle(
                    color: HabitColors.muted,
                    letterSpacing: 1.1,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
                DropdownButtonFormField<String>(
                  value: _settings.defaultCategory,
                  decoration: const InputDecoration(
                    labelText: 'Default category',
                    border: OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.white70,
                  ),
                  items: const [
                    DropdownMenuItem(value: 'General', child: Text('General')),
                    DropdownMenuItem(value: 'Health', child: Text('Health')),
                    DropdownMenuItem(
                      value: 'Learning',
                      child: Text('Learning'),
                    ),
                    DropdownMenuItem(value: 'Work', child: Text('Work')),
                    DropdownMenuItem(
                      value: 'Mindfulness',
                      child: Text('Mindfulness'),
                    ),
                  ],
                  onChanged: (value) async {
                    if (value == null) return;
                    setState(() => _settings.defaultCategory = value);
                    await _persist();
                  },
                ),
                const SizedBox(height: 8),
                SwitchListTile(
                  title: const Text('Show archived habits'),
                  subtitle: const Text('Include archived items in the list'),
                  value: _settings.showArchived,
                  activeColor: HabitColors.teal,
                  onChanged: (v) async {
                    setState(() => _settings.showArchived = v);
                    await _persist();
                  },
                ),
                SwitchListTile(
                  title: const Text('Sort by streak'),
                  subtitle: const Text('Highest current streak first'),
                  value: _settings.sortByStreak,
                  activeColor: HabitColors.teal,
                  onChanged: (v) async {
                    setState(() => _settings.sortByStreak = v);
                    await _persist();
                  },
                ),
                SwitchListTile(
                  title: const Text('Confirm before delete'),
                  subtitle: const Text('Ask before removing a habit'),
                  value: _settings.confirmBeforeDelete,
                  activeColor: HabitColors.teal,
                  onChanged: (v) async {
                    setState(() => _settings.confirmBeforeDelete = v);
                    await _persist();
                  },
                ),
                const Divider(height: 32),
                ListTile(
                  leading: const Icon(Icons.delete_forever_outlined,
                      color: HabitColors.teal),
                  title: const Text('Clear SQLite database'),
                  subtitle: const Text('Delete every habit permanently'),
                  onTap: _clearAll,
                ),
              ],
            ),
    );
  }
}
