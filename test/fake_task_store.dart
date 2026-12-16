import 'package:simple_task/data/task_store.dart';
import 'package:simple_task/models/task.dart';

/// A TaskStore that keeps tasks in a list, for widget tests
/// (sqflite does not run inside `flutter test`).
class FakeTaskStore implements TaskStore {
  final List<Task> tasks = [];
  int _nextId = 1;

  @override
  Future<List<Task>> getTasks() async => List.of(tasks);

  @override
  Future<Task> insert(Task task) async {
    final saved = task.withId(_nextId++);
    tasks.add(saved);
    return saved;
  }

  @override
  Future<void> update(Task task) async {
    final index = tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) tasks[index] = task;
  }

  @override
  Future<void> delete(int id) async {
    tasks.removeWhere((t) => t.id == id);
  }
}
