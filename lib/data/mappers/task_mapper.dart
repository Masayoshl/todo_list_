import 'package:drift/drift.dart';
import 'package:todo_app/data/datasources/app_database.dart';
import 'package:todo_app/domain/models/task.dart';

extension TaskMapper on TaskDrift {
  Task toDomain() => Task(
    id: id,
    categoryId: categoryId,
    title: title,
    description: description,
    createdAt: createdAt,
    isCompleted: isCompleted,
  );
}

extension TaskDomainMapper on Task {
  TasksCompanion toDrift() => TasksCompanion(
    categoryId: Value(categoryId),
    title: Value(title),
    description: Value(description),
    createdAt: Value(createdAt),
    isCompleted: Value(isCompleted),
  );
}
