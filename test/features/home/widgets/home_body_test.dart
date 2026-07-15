import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mocktail/mocktail.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:todo_app/domain/models/category.dart';
import 'package:todo_app/features/home/ui/bloc/home_bloc.dart';
import 'package:todo_app/features/home/ui/widget/category_list_tile.dart';
import 'package:todo_app/features/home/ui/widget/category_list_tile_view.dart';
import 'package:todo_app/features/home/ui/widget/home_body.dart';

import '../../../helpers/mocks/bloc/mock_home_bloc.dart';

void main() {
  late HomeBloc homeBloc;

  setUp(() {
    homeBloc = MockHomeBloc();
    when(() => homeBloc.stream).thenAnswer((_) => const Stream.empty());
  });

  Widget createTestWidget(HomeState state) {
    when(() => homeBloc.state).thenReturn(state);

    return MaterialApp(
      home: Scaffold(
        body: BlocProvider.value(value: homeBloc, child: const HomeBody()),
      ),
    );
  }

  group('HomeBody Widget Tests', () {
    testWidgets('displays loading indicator when state is HomeLoading', (
      tester,
    ) async {
      await tester.pumpWidget(createTestWidget(HomeLoading()));

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.byType(Center), findsOneWidget);
    });

    testWidgets('displays error message when state is HomeError', (
      tester,
    ) async {
      const errorMessage = 'Something went wrong';
      await tester.pumpWidget(createTestWidget(HomeError(errorMessage)));

      expect(find.text(errorMessage), findsOneWidget);
      expect(find.byType(Center), findsOneWidget);
    });

    testWidgets(
      'displays empty message when HomeLoaded with empty categories',
      (tester) async {
        await tester.pumpWidget(createTestWidget(HomeLoaded([])));

        expect(find.text('For now, there are no categories'), findsOneWidget);
        expect(find.byType(Center), findsOneWidget);
        expect(find.byType(CategoryListTileView), findsNothing);
      },
    );

    testWidgets(
      'displays CategoryListTileView when HomeLoaded with categories',
      (tester) async {
        // create test categories
        final categories = [
          Category(id: 1, title: 'Test Category', color: 'red'),
        ];

        await tester.pumpWidget(createTestWidget(HomeLoaded(categories)));

        expect(find.byType(CategoryListTileView), findsOneWidget);

        expect(find.byType(CategoryListTile), findsOneWidget);

        expect(find.text('For now, there are no categories'), findsNothing);
      },
    );

    testWidgets('displays default message for unknown state', (tester) async {
      await tester.pumpWidget(createTestWidget(HomeInitial()));

      expect(find.text('No categories found'), findsOneWidget);
      expect(find.byType(Center), findsOneWidget);
    });
  });
}
