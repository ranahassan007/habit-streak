import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/habit.dart';

class HabitDatabase {
  HabitDatabase._();
  static final HabitDatabase instance = HabitDatabase._();

  static const _dbName = 'habit_streak.db';
  static const _table = 'habits';
  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _open();
    return _db!;
  }

  Future<Database> _open() async {
    final path = join(await getDatabasesPath(), _dbName);
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_table (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            created_at TEXT NOT NULL,
            completed_dates TEXT NOT NULL,
            category TEXT NOT NULL,
            archived INTEGER NOT NULL DEFAULT 0
          )
        ''');
      },
    );
  }

  Future<Habit> insert(Habit habit) async {
    final db = await database;
    final id = await db.insert(_table, habit.toMap()..remove('id'));
    return habit.copyWith(id: id);
  }

  Future<List<Habit>> getAll({bool includeArchived = false}) async {
    final db = await database;
    final rows = includeArchived
        ? await db.query(_table, orderBy: 'created_at DESC')
        : await db.query(
            _table,
            where: 'archived = ?',
            whereArgs: [0],
            orderBy: 'created_at DESC',
          );
    return rows.map(Habit.fromMap).toList();
  }

  Future<void> update(Habit habit) async {
    final db = await database;
    await db.update(
      _table,
      habit.toMap(),
      where: 'id = ?',
      whereArgs: [habit.id],
    );
  }

  Future<void> delete(int id) async {
    final db = await database;
    await db.delete(_table, where: 'id = ?', whereArgs: [id]);
  }

  Future<void> clear() async {
    final db = await database;
    await db.delete(_table);
  }
}
