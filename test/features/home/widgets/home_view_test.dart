import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mocktail/mocktail.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/config/theme/cubit/theme_cubit.dart';
import 'package:todo_app/features/home/ui/bloc/home_bloc.dart';
import 'package:todo_app/features/home/ui/widget/home_body.dart';

import 'package:todo_app/features/home/ui/widget/home_view.dart';
import 'package:todo_app/shared/widgets/buttons/add_floating_action_button.dart';
import 'package:todo_app/shared/widgets/buttons/theme_mode_button.dart';

import '../../../helpers/mocks/bloc/mock_home_bloc.dart';
import '../../../helpers/mocks/bloc/mock_theme_cubit.dart';

void main() {
  late HomeBloc homeBloc;
  late ThemeCubit themeCubit;
  late MaterialApp app;
  setUp(() {
    //
    homeBloc = MockHomeBloc();
    when(() => homeBloc.state).thenReturn(HomeInitial());
    when(() => homeBloc.stream).thenAnswer((_) => const Stream.empty());
    //
    themeCubit = MockThemeCubit();
    when(() => themeCubit.state).thenReturn(ThemeState(isLight: true));
    when(() => themeCubit.stream).thenAnswer((_) => const Stream.empty());
    //
    app = MaterialApp(
      home: MultiBlocProvider(
        providers: [
          BlocProvider.value(value: homeBloc),
          BlocProvider.value(value: themeCubit),
        ],
        child: const HomeView(),
      ),
    );
  });

  testWidgets('HomeView displays correct UI structure', (tester) async {
    await tester.pumpWidget(app);

    // check UI structure

    // check scaffold
    expect(find.byType(Scaffold), findsOneWidget);

    // check appBar
    expect(find.byType(AppBar), findsOneWidget);

    // check appBar with title categories
    expect(find.text('Categories'), findsOneWidget);

    // check appBar with theme mode button
    expect(find.byType(ThemeModeButton), findsOneWidget);

    // check homeBody
    expect(find.byType(HomeBody), findsOneWidget);

    // check addFloatingActionButton
    expect(find.byType(AddFloatingActionButton), findsOneWidget);
  });
}
