part of 'category_bloc.dart';

sealed class CategoryEvent extends Equatable {
  const CategoryEvent();

  @override
  List<Object> get props => [];
}

final class LoadCategory extends CategoryEvent {
  final int categoryId;

  const LoadCategory(this.categoryId);

  @override
  List<Object> get props => [categoryId];
}

final class UpdateCategory extends CategoryEvent {
  final Category updatedCategory;

  const UpdateCategory(this.updatedCategory);

  @override
  List<Object> get props => [updatedCategory];
}

final class DeleteCategory extends CategoryEvent {
  final int categoryId;

  const DeleteCategory(this.categoryId);

  @override
  List<Object> get props => [categoryId];
}

final class AddTask extends CategoryEvent {
  final String taskTitle;
  final String? taskDescription;
  final int categoryId;

  const AddTask({
    required this.taskTitle,
    this.taskDescription,
    required this.categoryId,
  });

  @override
  List<Object> get props => [taskTitle, taskDescription ?? '', categoryId];
}

final class UpdateTask extends CategoryEvent {
  final Task task;

  const UpdateTask(this.task);

  @override
  List<Object> get props => [task];
}

final class DeleteTask extends CategoryEvent {
  final Task task;

  const DeleteTask(this.task);

  @override
  List<Object> get props => [task];
}

final class ToggleTaskCompletion extends CategoryEvent {
  final Task task;

  const ToggleTaskCompletion({required this.task});

  @override
  List<Object> get props => [task];
}
