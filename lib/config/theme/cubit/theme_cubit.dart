import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:todo_app/config/theme/app_theme.dart';

part 'theme_state.dart';

class ThemeCubit extends HydratedCubit<ThemeState> {
  ThemeCubit() : super(const ThemeState(isLight: true));

  void onChangeThemeMode() {
    emit(state.copyWith(isLight: !state.isLight));
  }

  @override
  ThemeState? fromJson(Map<String, dynamic> json) {
    return ThemeState(isLight: json['isLight'] as bool);
  }

  @override
  Map<String, dynamic>? toJson(ThemeState state) {
    return {'isLight': state.isLight};
  }
}
