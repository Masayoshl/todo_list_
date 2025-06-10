import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:bloc_test/bloc_test.dart';

import 'package:todo_app/config/theme/cubit/theme_cubit.dart';

void main() {
  setUpAll(() async {
    HydratedBloc.storage = await HydratedStorage.build(
      storageDirectory: HydratedStorageDirectory(
        Directory.systemTemp.createTempSync('hydrated_bloc_test').path,
      ),
    );
  });

  setUp(() async {
    await HydratedBloc.storage.clear();
  });

  group('ThemeCubit', () {
    blocTest<ThemeCubit, ThemeState>(
      'Initial state is ThemeState(isLight: true)',
      build: () => ThemeCubit(),
      verify: (cubit) {
        expect(cubit.state, const ThemeState(isLight: true));
      },
    );

    blocTest<ThemeCubit, ThemeState>(
      'emits [ThemeState(isLight: false)] when onChangeThemeMode is called once',
      build: () => ThemeCubit(),
      act: (cubit) => cubit.onChangeThemeMode(),
      expect: () => [const ThemeState(isLight: false)],
    );

    blocTest<ThemeCubit, ThemeState>(
      'emits [ThemeState(isLight: false), ThemeState(isLight: true)] when toggled twice',
      build: () => ThemeCubit(),
      act: (cubit) {
        cubit.onChangeThemeMode(); // -> false
        cubit.onChangeThemeMode(); // -> true
      },
      expect: () => [
        const ThemeState(isLight: false),
        const ThemeState(isLight: true),
      ],
    );

    test('toJson returns correct map', () {
      final cubit = ThemeCubit();
      final json = cubit.toJson(const ThemeState(isLight: false));
      expect(json, {'isLight': false});
    });

    test('fromJson returns correct state', () {
      final cubit = ThemeCubit();
      final state = cubit.fromJson({'isLight': true});
      expect(state, const ThemeState(isLight: true));
    });
  });

  test('restores previous state from storage', () async {
    final cubit1 = ThemeCubit();
    cubit1.onChangeThemeMode(); // -> false

    final id = cubit1.id;
    final stateJson = cubit1.toJson(cubit1.state);

    await cubit1.close();

    await HydratedBloc.storage.write(id, stateJson);

    final cubit2 = ThemeCubit();
    expect(cubit2.state, const ThemeState(isLight: false));
    await cubit2.close();
  });

  tearDownAll(() async {
    final dir = Directory.systemTemp.createTempSync('hydrated_bloc_test');
    await HydratedBloc.storage.clear();
    if (await dir.exists()) {
      await dir.delete(recursive: true);
    }
  });
}
