part of 'category_bloc.dart';

sealed class CategoryState extends Equatable {
  const CategoryState();

  @override
  List<Object> get props => [];
}

final class CategoryInitial extends CategoryState {}

final class CategoryLoading extends CategoryState {}

final class CategoryLoaded extends CategoryState {
  final Category category;
  final List<Task> tasks;

  const CategoryLoaded(this.category, this.tasks);

  List<Task> get completedTasks => tasks.where((t) => t.isCompleted).toList();
  List<Task> get pendingTasks => tasks.where((t) => !t.isCompleted).toList();

  @override
  List<Object> get props => [category, tasks];
}

final class CategoryError extends CategoryState {
  final String message;

  const CategoryError(this.message);

  @override
  List<Object> get props => [message];
}

final class CategoryDeleted extends CategoryState {}
