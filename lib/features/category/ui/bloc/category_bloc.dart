import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:todo_app/domain/models/category.dart';

import 'package:todo_app/domain/models/task.dart';
import 'package:todo_app/domain/repo/category_repo.dart';
import 'package:todo_app/domain/repo/task_repo.dart';

part 'category_event.dart';
part 'category_state.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  // ignore: unused_field
  final CategoryRepo _categoryRepo;
  final TaskRepo _taskRepo;
  CategoryBloc({required CategoryRepo categoryRepo, required TaskRepo taskRepo})
    : _categoryRepo = categoryRepo,
      _taskRepo = taskRepo,
      super(CategoryInitial()) {
    on<LoadCategory>(_onLoadCategory);
    on<UpdateCategory>(_onUpdateCategory);
    on<DeleteCategory>(_onDeleteCategory);
    on<AddTask>(_onAddTask);
    on<UpdateTask>(_onUpdateTask);
    on<DeleteTask>(_onDeleteTask);
    on<ToggleTaskCompletion>(_onToggleTaskCompletion);
  }
  Future<void> _onLoadCategory(
    LoadCategory event,
    Emitter<CategoryState> emit,
  ) async {
    emit(CategoryLoading());
    try {
      final category = await _categoryRepo.getCategoryById(event.categoryId);
      final tasks = await _taskRepo.getTasksByCategoryId(event.categoryId);

      emit(CategoryLoaded(category, tasks));
    } catch (e) {
      emit(CategoryError('Failed to load category: $e'));
    }
  }

  Future<void> _onUpdateCategory(
    UpdateCategory event,
    Emitter<CategoryState> emit,
  ) async {
    try {
      await _categoryRepo.updateCategory(event.updatedCategory);

      add(LoadCategory(event.updatedCategory.id!));
    } catch (e) {
      emit(CategoryError('Failed to update category: $e'));
    }
  }

  Future<void> _onDeleteCategory(
    DeleteCategory event,
    Emitter<CategoryState> emit,
  ) async {
    try {
      await _categoryRepo.deleteCategory(event.categoryId);
      emit(CategoryDeleted());
    } catch (e) {
      emit(CategoryError('Failed to delete category: $e'));
    }
  }

  Future<void> _onAddTask(AddTask event, Emitter<CategoryState> emit) async {
    try {
      final task = createTask(
        title: event.taskTitle,
        description: event.taskDescription ?? '',
        categoryId: event.categoryId,
      );
      await _taskRepo.addTask(task);
      add(LoadCategory(event.categoryId));
    } catch (e) {
      emit(CategoryError('Failed to add task: $e'));
    }
  }

  Future<void> _onToggleTaskCompletion(
    ToggleTaskCompletion event,
    Emitter<CategoryState> emit,
  ) async {
    try {
      await _taskRepo.toggleTaskCompletion(
        event.task.id!,
        !event.task.isCompleted,
      );
      add(LoadCategory(event.task.categoryId));
    } catch (e) {
      emit(CategoryError('Failed to toggle task completion: $e'));
    }
  }

  Future<void> _onUpdateTask(
    UpdateTask event,
    Emitter<CategoryState> emit,
  ) async {
    try {
      await _taskRepo.updateTask(event.task);
      add(LoadCategory(event.task.categoryId));
    } catch (e) {
      emit(CategoryError('Failed to update task: $e'));
    }
  }

  Future<void> _onDeleteTask(
    DeleteTask event,
    Emitter<CategoryState> emit,
  ) async {
    try {
      await _taskRepo.deleteTask(event.task.id!);
      add(LoadCategory(event.task.categoryId));
    } catch (e) {
      emit(CategoryError('Failed to delete task: $e'));
    }
  }

  Task createTask({
    required String title,
    required String description,
    required int categoryId,
  }) {
    return Task(
      id: null, // ID will be assigned by the database
      title: title,
      description: description,
      isCompleted: false,
      createdAt: DateTime.now(),
      categoryId: categoryId,
    );
  }
}
