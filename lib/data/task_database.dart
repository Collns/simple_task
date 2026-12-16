import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/task.dart';
import 'task_store.dart';

/// Saves the tasks in an SQLite database with the sqflite package, so they
/// are still there after the app is closed and opened again.
class TaskDatabase implements TaskStore {
  TaskDatabase._();

  /// One shared instance, so the database is only opened once.
  static final TaskDatabase instance = TaskDatabase._();

  static const String _fileName = 'simple_task.db';
  static const String _table = 'tasks';

  Database? _database;

  Future<Database> get _db async => _database ??= await _open();

  Future<Database> _open() async {
    final path = join(await getDatabasesPath(), _fileName);
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        // deadline is stored as milliseconds since 1970, colour as an ARGB
        // int, and the photo as bytes in the img column (null if none).
        return db.execute('''
          CREATE TABLE $_table (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            description TEXT NOT NULL,
            deadline INTEGER NOT NULL,
            color INTEGER NOT NULL,
            img BLOB
          )
        ''');
      },
    );
  }

  @override
  Future<List<Task>> getTasks() async {
    final db = await _db;
    final rows = await db.query(_table, orderBy: 'id ASC');
    return rows.map(Task.fromMap).toList();
  }

  @override
  Future<Task> insert(Task task) async {
    final db = await _db;
    final id = await db.insert(_table, task.toMap());
    return task.withId(id);
  }

  @override
  Future<void> update(Task task) async {
    final db = await _db;
    // WHERE id = ? so only this one task changes.
    await db.update(
      _table,
      task.toMap(),
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  @override
  Future<void> delete(int id) async {
    final db = await _db;
    await db.delete(_table, where: 'id = ?', whereArgs: [id]);
  }
}
