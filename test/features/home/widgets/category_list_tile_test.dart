import 'package:flutter/material.dart';

import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/config/theme/app_theme.dart';
import 'package:todo_app/core/enums/category_colors.dart';

import 'package:todo_app/domain/models/category.dart';
import 'package:todo_app/features/home/ui/widget/category_list_tile.dart';
import 'package:todo_app/features/home/ui/widget/category_list_tile_view.dart';

void main() {
  group('CategoryListTile Widget Tests', () {
    Widget createTestWidget({
      required String label,
      required Color categoryColor,
      VoidCallback? onTap,
      VoidCallback? onLongPress,
    }) {
      return MaterialApp(
        home: Scaffold(
          body: CategoryListTile(
            label: label,
            categoryColor: categoryColor,
            onTap: onTap ?? () {},
            onLongPress: onLongPress ?? () {},
          ),
        ),
      );
    }

    testWidgets('displays correct label and basic structure', (tester) async {
      await tester.pumpWidget(
        createTestWidget(label: 'Test Category', categoryColor: Colors.blue),
      );

      expect(find.text('Test Category'), findsOneWidget);
      expect(find.byType(InkWell), findsOneWidget);
      expect(find.byIcon(Icons.format_list_bulleted_rounded), findsOneWidget);
      expect(find.byIcon(Icons.chevron_right_rounded), findsOneWidget);
    });

    testWidgets('applies correct color scheme from categoryColor', (
      tester,
    ) async {
      const testColor = Colors.redAccent;
      await tester.pumpWidget(
        createTestWidget(label: 'Red Category', categoryColor: testColor),
      );

      final ink = tester.widget<Ink>(find.byType(Ink));
      final decoration = ink.decoration as BoxDecoration;

      final theme = Theme.of(tester.element(find.byType(CategoryListTile)));
      final expectedColorScheme = AppTheme.createColorScheme(
        brightness: theme.brightness,
        seedColor: testColor,
      );

      expect(decoration.color, expectedColorScheme.primary);
    });

    testWidgets('text color matches color scheme', (tester) async {
      const testColor = Colors.greenAccent;
      await tester.pumpWidget(
        createTestWidget(label: 'Green Category', categoryColor: testColor),
      );

      final textWidget = tester.widget<Text>(find.text('Green Category'));
      final theme = Theme.of(tester.element(find.byType(CategoryListTile)));
      final expectedColorScheme = AppTheme.createColorScheme(
        brightness: theme.brightness,
        seedColor: testColor,
      );

      expect(textWidget.style?.color, expectedColorScheme.onPrimaryFixed);
    });

    testWidgets('icons have correct color', (tester) async {
      const testColor = Colors.purple;
      await tester.pumpWidget(
        createTestWidget(label: 'Purple Category', categoryColor: testColor),
      );

      final icons = tester.widgetList<Icon>(find.byType(Icon));
      final theme = Theme.of(tester.element(find.byType(CategoryListTile)));
      final expectedColorScheme = AppTheme.createColorScheme(
        brightness: theme.brightness,
        seedColor: testColor,
      );

      for (final icon in icons) {
        expect(icon.color, expectedColorScheme.onPrimaryFixed);
      }
    });

    testWidgets('responds to tap', (tester) async {
      bool tapped = false;

      await tester.pumpWidget(
        createTestWidget(
          label: 'Tappable Category',
          categoryColor: Colors.blue,
          onTap: () => tapped = true,
        ),
      );

      await tester.tap(find.byType(InkWell));
      expect(tapped, isTrue);
    });

    testWidgets('responds to long press', (tester) async {
      bool longPressed = false;

      await tester.pumpWidget(
        createTestWidget(
          label: 'Long Pressable Category',
          categoryColor: Colors.blue,
          onLongPress: () => longPressed = true,
        ),
      );

      await tester.longPress(find.byType(InkWell));
      expect(longPressed, isTrue);
    });

    testWidgets('truncates long text with ellipsis', (tester) async {
      const longText =
          'This is a very long category name that should be truncated';

      await tester.pumpWidget(
        createTestWidget(label: longText, categoryColor: Colors.blue),
      );

      final textWidget = tester.widget<Text>(find.text(longText));
      expect(textWidget.maxLines, 1);
      expect(textWidget.overflow, TextOverflow.ellipsis);
    });

    testWidgets('has correct height', (tester) async {
      await tester.pumpWidget(
        createTestWidget(label: 'Test Category', categoryColor: Colors.blue),
      );

      final container = tester.widget<Container>(find.byType(Container));
      expect(container.constraints?.maxHeight, 68.0);
    });
  });

  group('CategoryListTileView Widget Tests', () {
    Widget createListViewTestWidget(List<Category> categories) {
      return MaterialApp(
        home: Scaffold(body: CategoryListTileView(categories: categories)),
      );
    }

    testWidgets('displays correct number of categories', (tester) async {
      final categories = [
        Category(id: 1, title: 'Work', color: 'blue'),
        Category(id: 2, title: 'Personal', color: 'green'),
        Category(id: 3, title: 'Shopping', color: 'red'),
      ];

      await tester.pumpWidget(createListViewTestWidget(categories));

      expect(find.byType(CategoryListTile), findsNWidgets(3));
      expect(find.text('Work'), findsOneWidget);
      expect(find.text('Personal'), findsOneWidget);
      expect(find.text('Shopping'), findsOneWidget);
    });

    testWidgets('applies correct colors from CategoryColor enum', (
      tester,
    ) async {
      final categories = [
        Category(id: 1, title: 'Blue Category', color: 'blue'),
        Category(id: 2, title: 'Green Category', color: 'green'),
      ];

      await tester.pumpWidget(createListViewTestWidget(categories));

      // Проверяем что CategoryListTile получили правильные цвета
      final tiles = tester.widgetList<CategoryListTile>(
        find.byType(CategoryListTile),
      );

      expect(tiles.first.categoryColor, CategoryColor.blue.color);
      expect(tiles.last.categoryColor, CategoryColor.green.color);
    });

    testWidgets('handles empty categories list', (tester) async {
      await tester.pumpWidget(createListViewTestWidget([]));

      expect(find.byType(CategoryListTile), findsNothing);
      expect(find.byType(ListView), findsOneWidget);
    });
  });

  group('CategoryColor Tests', () {
    test('fromString returns correct color', () {
      expect(CategoryColor.fromString('blue'), CategoryColor.blue);
      expect(CategoryColor.fromString('red'), CategoryColor.red);
      expect(CategoryColor.fromString('green'), CategoryColor.green);
    });

    test('fromString falls back to green for unknown color', () {
      expect(CategoryColor.fromString('unknown'), CategoryColor.green);
      expect(CategoryColor.fromString(''), CategoryColor.green);
    });

    test('toJson returns correct string', () {
      expect(CategoryColor.blue.toJson(), 'blue');
      expect(CategoryColor.red.toJson(), 'red');
    });
  });
}
