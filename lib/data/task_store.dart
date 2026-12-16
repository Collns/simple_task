import '../models/task.dart';

/// What the screens need from storage. The app uses [TaskDatabase]
/// (SQLite); the widget tests use an in-memory version instead, because
/// sqflite does not run inside `flutter test`.
abstract class TaskStore {
  /// All saved tasks, in the order they were added.
  Future<List<Task>> getTasks();

  /// Saves a new task and returns it with the id the database gave it.
  Future<Task> insert(Task task);

  /// Saves changes to the task with the same id.
  Future<void> update(Task task);

  /// Deletes the task with this id.
  Future<void> delete(int id);
}
