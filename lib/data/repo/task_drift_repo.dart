import 'dart:developer';

import 'package:drift/drift.dart';
import 'package:todo_app/data/datasources/app_database.dart';
import 'package:todo_app/di/injector.dart';
import 'package:todo_app/domain/models/task.dart';
import 'package:todo_app/domain/repo/task_repo.dart';

class TaskDriftRepo extends TaskRepo {
  final AppDatabase _appDatabase = getIt.get<AppDatabase>();
  @override
  Future<void> addTask(Task todo) async {
    try {
      await _appDatabase
          .into(_appDatabase.tasks)
          .insert(
            TasksCompanion(
              categoryId: Value(todo.categoryId),
              title: Value(todo.title),
              description: Value(todo.description),
              createdAt: Value(todo.createdAt),
              isCompleted: Value(todo.isCompleted),
            ),
          );

      log('Task added successfully: ${todo.title}');
    } catch (e) {
      log('Error add task: $e');
    }
  }

  @override
  Future<void> deleteTask(int id) async {
    try {
      final taskToDelete = _appDatabase.delete(_appDatabase.tasks)
        ..where((tbl) => tbl.id.equals(id));
      await taskToDelete.go();

      log('Task deleted successfully: $id');
    } catch (e) {
      log('Error deleting task: $e');
      rethrow;
    }
  }

  @override
  Future<List<Task>> getTasksByCategoryId(int categoryId) async {
    try {
      final query = _appDatabase.select(_appDatabase.tasks)
        ..where((tbl) => tbl.categoryId.equals(categoryId));

      final tasks = await query.get();
      log('Fetched ${tasks.length} tasks for category ID: $categoryId');
      return tasks
          .map(
            (driftTask) => Task(
              id: driftTask.id,
              categoryId: driftTask.categoryId,
              title: driftTask.title,
              description: driftTask.description,
              createdAt: driftTask.createdAt,
              isCompleted: driftTask.isCompleted,
            ),
          )
          .toList();
    } catch (e) {
      log('Error fetching tasks: $e');
      rethrow;
    }
  }

  @override
  Future<void> updateTask(Task task) async {
    if (task.id == null) {
      throw ArgumentError('task ID cannot be null for update');
    }
    try {
      final query = _appDatabase.update(_appDatabase.tasks)
        ..where((tbl) => tbl.id.equals(task.id!));
      await query.write(
        TasksCompanion(
          id: Value(task.id!),
          categoryId: Value(task.categoryId),
          title: Value(task.title),
          description: Value(task.description),
          createdAt: Value(task.createdAt),
          isCompleted: Value(task.isCompleted),
        ),
      );
    } catch (e) {
      log('Error updating task: $e');
      rethrow;
    }
  }

  @override
  Future<Task> getTaskById(int id) async {
    try {
      final query = _appDatabase.select(_appDatabase.tasks)
        ..where((tbl) => tbl.id.equals(id));

      final task = await query.getSingle();

      log('Fetched task by ID: $id');

      return Task(
        id: task.id,
        categoryId: task.categoryId,
        title: task.title,
        description: task.description,
        createdAt: task.createdAt,
        isCompleted: task.isCompleted,
      );
    } catch (e) {
      log('Error getting task by ID: $e');
      rethrow;
    }
  }

  @override
  Future<void> toggleTaskCompletion(int id, bool isCompleted) async {
    try {
      final query = _appDatabase.update(_appDatabase.tasks)
        ..where((tbl) => tbl.id.equals(id));

      await query.write(TasksCompanion(isCompleted: Value(isCompleted)));

      log('Task completion status updated for ID: $id to $isCompleted');
    } catch (e) {
      log('Error updating task status: $e');
      rethrow;
    }
  }
}
