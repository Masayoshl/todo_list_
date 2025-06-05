part of 'home_bloc.dart';

sealed class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object> get props => [];
}

final class HomeInitial extends HomeState {}

final class HomeLoading extends HomeState {}

final class HomeLoaded extends HomeState {
  final List<Category> categories;

  const HomeLoaded(this.categories);

  @override
  List<Object> get props => [categories];
}

final class HomeEmpty extends HomeState {
  const HomeEmpty();

  @override
  List<Object> get props => [];
}

final class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object> get props => [message];
}
