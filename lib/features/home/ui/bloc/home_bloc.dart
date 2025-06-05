import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:todo_app/core/enums/category_colors.dart';
import 'package:todo_app/domain/models/category.dart';
import 'package:todo_app/domain/repo/category_repo.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final CategoryRepo categoryRepo;

  HomeBloc(this.categoryRepo) : super(HomeInitial()) {
    on<LoadCategories>(_onLoadCategories);
    on<AddCategory>(_onAddCategory);
    on<DeleteCategory>(_onDeleteCategory);
    on<UpdateCategory>(_onUpdateCategory);
  }

  Future<void> _onLoadCategories(
    LoadCategories event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoading());
    try {
      final categories = await categoryRepo.getAllCategories();
      if (categories.isEmpty) {
        emit(HomeEmpty());
        return;
      }
      emit(HomeLoaded(categories));
    } catch (e) {
      emit(HomeError('Failed to load categories: $e'));
    }
  }

  Future<void> _onAddCategory(
    AddCategory event,
    Emitter<HomeState> emit,
  ) async {
    try {
      final newCategory = createCategory(
        title: event.title,
        color: event.color,
      );

      await categoryRepo.addCategory(newCategory);

      add(LoadCategories());
    } catch (e) {
      emit(HomeError('Failed to add category: $e'));
    }
  }

  Future<void> _onDeleteCategory(
    DeleteCategory event,
    Emitter<HomeState> emit,
  ) async {
    try {
      await categoryRepo.deleteCategory(event.id);
      add(LoadCategories());
    } catch (e) {
      emit(HomeError('Failed to delete category: $e'));
    }
  }

  Future<void> _onUpdateCategory(
    UpdateCategory event,
    Emitter<HomeState> emit,
  ) async {
    try {
      await categoryRepo.updateCategory(event.category);
      add(LoadCategories());
    } catch (e) {
      emit(HomeError('Failed to update category: $e'));
    }
  }

  Category createCategory({
    required String title,
    required CategoryColor color,
  }) {
    return Category(
      id: null, // ID will be assigned by the database
      title: title,
      color: color.name,
    );
  }
}
