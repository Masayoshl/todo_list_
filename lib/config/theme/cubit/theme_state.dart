part of 'theme_cubit.dart';

class ThemeState extends Equatable {
  const ThemeState({required this.isLight});
  final bool isLight;

  ThemeData get theme => isLight ? AppTheme.lightTheme : AppTheme.darkTheme;

  ThemeState copyWith({bool? isLight}) {
    return ThemeState(isLight: isLight ?? this.isLight);
  }

  @override
  List<Object> get props => [isLight];
}
