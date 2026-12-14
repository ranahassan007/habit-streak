import 'package:flutter/material.dart';

import '../database/habit_database.dart';
import '../models/habit.dart';
import '../services/settings_service.dart';
import '../theme/app_theme.dart';
import '../widgets/app_drawer.dart';
import '../widgets/brand_logo.dart';

class HabitsScreen extends StatefulWidget {
  const HabitsScreen({super.key});

  @override
  State<HabitsScreen> createState() => _HabitsScreenState();
}

class _HabitsScreenState extends State<HabitsScreen> {
  final _controller = TextEditingController();
  final _settings = SettingsService.instance;
  final _db = HabitDatabase.instance;

  List<Habit> _habits = [];
  bool _ready = false;
  late final String _today;

  static const categories = [
    'General',
    'Health',
    'Learning',
    'Work',
    'Mindfulness',
  ];

  @override
  void initState() {
    super.initState();
    _today = Habit.todayKey();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    await _settings.load();
    await _refresh();
    if (!mounted) return;
    setState(() => _ready = true);
  }

  Future<void> _refresh() async {
    var list = await _db.getAll(includeArchived: _settings.showArchived);
    if (_settings.sortByStreak) {
      list = [...list]..sort(
          (a, b) => b.currentStreak(_today).compareTo(a.currentStreak(_today)),
        );
    }
    if (!mounted) return;
    setState(() => _habits = list);
  }

  Future<void> _reloadSettings() async {
    await _settings.load();
    await _refresh();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _addHabit() async {
    final name = _controller.text.trim();
    if (name.isEmpty) return;
    await _db.insert(
      Habit(
        name: name,
        createdAt: DateTime.now(),
        category: _settings.defaultCategory,
      ),
    );
    _controller.clear();
    await _refresh();
  }

  Future<void> _toggle(Habit habit) async {
    final done = habit.isDoneOn(_today);
    final updated = habit.copyWith(
      completedDates: done
          ? habit.completedDates.where((d) => d != _today).toList()
          : [...habit.completedDates, _today],
    );
    await _db.update(updated);
    await _refresh();
  }

  Future<void> _editHabit(Habit habit) async {
    final nameController = TextEditingController(text: habit.name);
    var category = habit.category;
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setLocal) {
            return AlertDialog(
              title: const Text('Edit habit'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: 'Name',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: categories.contains(category) ? category : 'General',
                    decoration: const InputDecoration(
                      labelText: 'Category',
                      border: OutlineInputBorder(),
                    ),
                    items: categories
                        .map(
                          (c) => DropdownMenuItem(value: c, child: Text(c)),
                        )
                        .toList(),
                    onChanged: (v) {
                      if (v == null) return;
                      setLocal(() => category = v);
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );
    if (saved != true) return;
    final name = nameController.text.trim();
    if (name.isEmpty) return;
    await _db.update(habit.copyWith(name: name, category: category));
    await _refresh();
  }

  Future<void> _archiveHabit(Habit habit) async {
    await _db.update(habit.copyWith(archived: !habit.archived));
    await _refresh();
  }

  Future<void> _deleteHabit(Habit habit) async {
    if (_settings.confirmBeforeDelete) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Delete habit?'),
          content: Text('Remove “${habit.name}” and its streak history.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Delete'),
            ),
          ],
        ),
      );
      if (ok != true) return;
    }
    if (habit.id != null) {
      await _db.delete(habit.id!);
      await _refresh();
    }
  }

  int get _doneToday =>
      _habits.where((h) => !h.archived && h.isDoneOn(_today)).length;

  int get _activeCount => _habits.where((h) => !h.archived).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(onSettingsChanged: _reloadSettings),
      appBar: AppBar(
        title: const Row(
          children: [
            BrandIconMark(size: 28),
            SizedBox(width: 10),
            Text('Habit Streak', style: TextStyle(fontWeight: FontWeight.w800)),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: _refresh,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: !_ready
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
                children: [
                  const Text(
                    'CRUD · SQLITE · DAILY STREAKS',
                    style: TextStyle(
                      color: HabitColors.muted,
                      letterSpacing: 1.2,
                      fontWeight: FontWeight.w700,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Add habits, check them off each day, and watch streaks grow. Everything saves locally in SQLite.',
                    style: TextStyle(color: HabitColors.muted, height: 1.4),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: HabitColors.teal,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: _summaryStat(
                            'Today',
                            '$_doneToday / $_activeCount',
                          ),
                        ),
                        Expanded(
                          child: _summaryStat(
                            'Active',
                            '$_activeCount',
                          ),
                        ),
                        Expanded(
                          child: _summaryStat(
                            'Best',
                            _habits.isEmpty
                                ? '0'
                                : '${_habits.map((h) => h.currentStreak(_today)).fold<int>(0, (a, b) => a > b ? a : b)}',
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _controller,
                          textInputAction: TextInputAction.done,
                          onSubmitted: (_) => _addHabit(),
                          decoration: const InputDecoration(
                            hintText: 'New habit — e.g. Read 20 pages',
                            filled: true,
                            fillColor: Colors.white70,
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      FilledButton(
                        onPressed: _addHabit,
                        child: const Text('Add'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  if (_habits.isEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: HabitColors.teal.withValues(alpha: 0.25),
                        ),
                        color: Colors.white.withValues(alpha: 0.7),
                      ),
                      child: const Column(
                        children: [
                          Text(
                            'No habits yet',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: HabitColors.teal,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Add one small daily action. Checking it off builds your streak.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: HabitColors.muted,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    ..._habits.map(_habitTile),
                ],
              ),
            ),
    );
  }

  Widget _summaryStat(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: const Color(0xFFF0FDFA).withValues(alpha: 0.7),
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Color(0xFFF0FDFA),
            fontSize: 22,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }

  Widget _habitTile(Habit habit) {
    final checked = habit.isDoneOn(_today);
    final streak = habit.currentStreak(_today);

    return Dismissible(
      key: ValueKey('habit-${habit.id}'),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) async {
        await _deleteHabit(habit);
        return false;
      },
      background: Container(
        alignment: Alignment.centerRight,
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: Colors.red.shade400,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.85),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: habit.archived
                ? HabitColors.muted.withValues(alpha: 0.3)
                : HabitColors.mist,
          ),
        ),
        child: ListTile(
          leading: Checkbox(
            value: checked,
            activeColor: HabitColors.teal,
            onChanged: habit.archived ? null : (_) => _toggle(habit),
          ),
          title: Text(
            habit.name,
            style: TextStyle(
              decoration: checked ? TextDecoration.lineThrough : null,
              color: checked || habit.archived
                  ? HabitColors.muted
                  : HabitColors.ink,
              fontWeight: FontWeight.w700,
            ),
          ),
          subtitle: Text(
            [
              habit.category,
              if (habit.archived) 'archived',
              streak > 0 ? '$streak-day streak' : 'Start a streak today',
              '${habit.totalCompletions} total',
            ].join(' · '),
            style: const TextStyle(color: HabitColors.muted),
          ),
          trailing: PopupMenuButton<String>(
            onSelected: (value) async {
              switch (value) {
                case 'edit':
                  await _editHabit(habit);
                case 'archive':
                  await _archiveHabit(habit);
                case 'delete':
                  await _deleteHabit(habit);
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'edit', child: Text('Edit')),
              PopupMenuItem(
                value: 'archive',
                child: Text(habit.archived ? 'Unarchive' : 'Archive'),
              ),
              const PopupMenuItem(value: 'delete', child: Text('Delete')),
            ],
          ),
        ),
      ),
    );
  }
}
