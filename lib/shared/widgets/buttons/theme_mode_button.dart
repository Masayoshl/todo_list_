import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/config/theme/cubit/theme_cubit.dart';

class ThemeModeButton extends StatelessWidget {
  const ThemeModeButton({super.key});

  @override
  Widget build(BuildContext context) {
    final themeCubit = context.read<ThemeCubit>();
    return IconButton(
      onPressed: () {
        themeCubit.onChangeThemeMode();
      },
      isSelected: themeCubit.state.isLight,
      icon: const Icon(Icons.dark_mode_rounded),

      selectedIcon: Icon(Icons.light_mode_rounded),
      iconSize: 32,
      tooltip: 'Change theme mode',
    );
  }
}
