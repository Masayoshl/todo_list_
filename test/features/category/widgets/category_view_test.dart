import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:todo_app/config/theme/app_theme.dart';
import 'package:todo_app/core/enums/category_colors.dart';

import 'package:todo_app/domain/models/category.dart';
import 'package:todo_app/domain/models/task.dart';
import 'package:todo_app/features/category/ui/bloc/category_bloc.dart';
import 'package:todo_app/features/category/ui/enums/category_page_destinations.dart';
import 'package:todo_app/features/category/ui/widgets/category_appbar.dart';
import 'package:todo_app/features/category/ui/widgets/category_body.dart';
import 'package:todo_app/features/category/ui/widgets/category_view.dart';
import 'package:todo_app/shared/widgets/buttons/add_floating_action_button.dart';

import '../../../helpers/mocks/bloc/mock_category_bloc.dart';

void main() {
  late CategoryBloc categoryBloc;

  // Test data
  final mockCategory = Category(id: 1, title: 'Work', color: 'blue');
  final mockTasks = [
    Task(
      id: 1,
      title: 'Task 1',
      isCompleted: false,
      categoryId: 1,
      description: 'Description',
      createdAt: DateTime.now(),
    ),
  ];

  setUp(() {
    //
    categoryBloc = MockCategoryBloc();
    when(() => categoryBloc.state).thenReturn(CategoryInitial());
    when(() => categoryBloc.stream).thenAnswer((_) => const Stream.empty());
    //
  });
  Widget createTestWidget(CategoryState state) {
    when(() => categoryBloc.state).thenReturn(state);

    return MaterialApp(
      home: BlocProvider<CategoryBloc>.value(
        value: categoryBloc,
        child: const CategoryView(),
      ),
    );
  }

  group('State Management', () {
    testWidgets('displays loading indicator for CategoryLoading state', (
      tester,
    ) async {
      await tester.pumpWidget(createTestWidget(CategoryLoading()));

      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      expect(find.byType(Center), findsOneWidget);

      expect(find.byType(CategoryAppBar), findsNothing);
    });

    testWidgets('displays loading indicator for CategoryInitial state', (
      tester,
    ) async {
      await tester.pumpWidget(createTestWidget(CategoryInitial()));

      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      expect(find.byType(Center), findsOneWidget);

      expect(find.byType(CategoryAppBar), findsNothing);
    });

    testWidgets('displays error message for CategoryError state', (
      tester,
    ) async {
      const errorMessage = 'Failed to load category';
      await tester.pumpWidget(createTestWidget(CategoryError(errorMessage)));

      expect(find.text(errorMessage), findsOneWidget);

      expect(find.byType(Center), findsOneWidget);

      expect(find.byType(CircularProgressIndicator), findsNothing);
    });

    testWidgets('displays empty widget for unknown state', (tester) async {
      await tester.pumpWidget(createTestWidget(CategoryDeleted()));

      expect(find.byType(SizedBox), findsOneWidget);
    });

    group('CategoryLoaded State', () {
      testWidgets('displays complete UI structure when CategoryLoaded', (
        tester,
      ) async {
        await tester.pumpWidget(
          createTestWidget(CategoryLoaded(mockCategory, mockTasks)),
        );

        // Basic structure
        expect(find.byType(Scaffold), findsOneWidget); // Outer + Inner scaffold
        expect(find.byType(CategoryAppBar), findsOneWidget);
        expect(find.byType(CategoryBody), findsOneWidget);
        expect(find.byType(AddFloatingActionButton), findsOneWidget);
      });

      testWidgets('creates correct number of tabs', (tester) async {
        await tester.pumpWidget(
          createTestWidget(CategoryLoaded(mockCategory, mockTasks)),
        );

        final tabs = tester.widgetList<Tab>(find.byType(Tab));
        expect(tabs.length, CategoryPageDestinations.values.length);
      });

      testWidgets('tab controller has correct length', (tester) async {
        await tester.pumpWidget(
          createTestWidget(CategoryLoaded(mockCategory, mockTasks)),
        );

        final tabController = tester
            .widget<TabBar>(find.byType(TabBar))
            .controller;

        expect(tabController?.length, CategoryPageDestinations.values.length);
      });

      testWidgets('applies theme from category color', (tester) async {
        await tester.pumpWidget(
          createTestWidget(CategoryLoaded(mockCategory, mockTasks)),
        );

        final theme = Theme.of(tester.element(find.byType(Scaffold)));

        final Color expectedColor = AppTheme.createColorScheme(
          brightness: theme.brightness,
          seedColor: CategoryColor.fromString(mockCategory.color).color,
        ).primary;
        expect(theme.colorScheme.primary, expectedColor);
      });

      testWidgets('passes correct data to child widgets', (tester) async {
        await tester.pumpWidget(
          createTestWidget(CategoryLoaded(mockCategory, mockTasks)),
        );

        final appBar = tester.widget<CategoryAppBar>(
          find.byType(CategoryAppBar),
        );
        expect(appBar.category, mockCategory);
        expect(appBar.tabs.length, CategoryPageDestinations.values.length);
      });
    });
  });
}
