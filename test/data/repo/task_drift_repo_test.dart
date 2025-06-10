import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/data/datasources/app_database.dart';
import 'package:todo_app/data/repo/task_drift_repo.dart';
import 'package:todo_app/domain/models/task.dart';
import 'package:drift/native.dart';

void main() {
  late AppDatabase db;
  late TaskDriftRepo repo;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = TaskDriftRepo(db);
  });

  tearDown(() async {
    await db.close();
  });

  group('TaskDriftRepo', () {
    test('addTask adds task and getTaskById retrieves it', () async {
      final task = Task(
        categoryId: 1,
        title: 'Test Task',
        description: 'This is a test task',
        createdAt: DateTime.now(),
      );

      await repo.addTask(task);

      final allTasks = await repo.getTasksByCategoryId(1);
      expect(allTasks.length, 1);
      expect(allTasks.first.title, 'Test Task');
    });

    test('deleteTask removes the task', () async {
      final task = Task(
        categoryId: 1,
        title: 'To Delete',
        description: '',
        createdAt: DateTime.now(),
      );

      await repo.addTask(task);
      final added = (await repo.getTasksByCategoryId(1)).first;

      await repo.deleteTask(added.id!);

      final allTasks = await repo.getTasksByCategoryId(1);
      expect(allTasks, isEmpty);
    });

    test('updateTask updates the task', () async {
      final task = Task(
        categoryId: 1,
        title: 'Old',
        description: '',
        createdAt: DateTime.now(),
      );

      await repo.addTask(task);
      final added = (await repo.getTasksByCategoryId(1)).first;

      final updated = added.copyWith(title: 'Updated');
      await repo.updateTask(updated);

      final fetched = await repo.getTaskById(added.id!);
      expect(fetched.title, 'Updated');
    });

    test('toggleTaskCompletion flips completion', () async {
      final task = Task(
        categoryId: 1,
        title: 'Complete Me',
        description: '',
        createdAt: DateTime.now(),
      );

      await repo.addTask(task);
      final added = (await repo.getTasksByCategoryId(1)).first;

      await repo.toggleTaskCompletion(added.id!, true);
      final toggled = await repo.getTaskById(added.id!);

      expect(toggled.isCompleted, true);
    });
  });
}
