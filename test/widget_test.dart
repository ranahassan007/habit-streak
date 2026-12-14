import 'package:flutter_test/flutter_test.dart';
import 'package:habit_streak/models/habit.dart';
import 'package:habit_streak/services/settings_service.dart';

void main() {
  test('Habit maps to and from database rows', () {
    final habit = Habit(
      id: 1,
      name: 'Read 20 pages',
      createdAt: DateTime(2026, 12, 14, 10),
      completedDates: const ['2026-12-13', '2026-12-14'],
      category: 'Learning',
    );

    final map = habit.toMap();
    final restored = Habit.fromMap(map);

    expect(restored.id, 1);
    expect(restored.name, 'Read 20 pages');
    expect(restored.completedDates, ['2026-12-13', '2026-12-14']);
    expect(restored.category, 'Learning');
  });

  test('currentStreak counts consecutive days including today', () {
    final habit = Habit(
      name: 'Walk',
      createdAt: DateTime(2026, 12, 10),
      completedDates: const ['2026-12-12', '2026-12-13', '2026-12-14'],
    );
    expect(habit.currentStreak('2026-12-14'), 3);
  });

  test('currentStreak allows missing today and counts yesterday chain', () {
    final habit = Habit(
      name: 'Walk',
      createdAt: DateTime(2026, 12, 10),
      completedDates: const ['2026-12-12', '2026-12-13'],
    );
    expect(habit.currentStreak('2026-12-14'), 2);
  });

  test('SettingsService has sensible defaults', () {
    final settings = SettingsService.instance;
    expect(settings.confirmBeforeDelete, isTrue);
    expect(settings.defaultCategory, 'General');
  });
}
