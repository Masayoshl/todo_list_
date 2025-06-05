part of 'home_bloc.dart';

sealed class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object> get props => [];
}

final class LoadCategories extends HomeEvent {}

final class AddCategory extends HomeEvent {
  final String title;
  final CategoryColor color;

  const AddCategory(this.title, this.color);

  @override
  List<Object> get props => [title, color];
}

final class DeleteCategory extends HomeEvent {
  final int id;

  const DeleteCategory(this.id);

  @override
  List<Object> get props => [id];
}

final class UpdateCategory extends HomeEvent {
  final Category category;

  const UpdateCategory(this.category);

  @override
  List<Object> get props => [category];
}
