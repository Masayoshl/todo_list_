import 'package:todo_app/domain/models/task.dart';

abstract class TaskRepo {
  Future<List<Task>> getTasksByCategoryId(int categoryId);

  Future<void> addTask(Task todo);

  Future<Task> getTaskById(int id);

  Future<void> updateTask(Task todo);

  Future<void> deleteTask(int id);

  Future<void> toggleTaskCompletion(int id, bool isCompleted);
}
