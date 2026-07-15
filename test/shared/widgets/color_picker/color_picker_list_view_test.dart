import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/core/enums/category_colors.dart';
import 'package:todo_app/shared/widgets/color_picker/color_picker_list_view.dart';
import 'package:todo_app/shared/widgets/color_picker/color_picker_item.dart';

void main() {
  group('ColorPickerListView', () {
    testWidgets('should render all available colors', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ColorPickerListView(onColorSelected: (color) {}),
          ),
        ),
      );

      expect(
        find.byType(ColorPikerItem),
        findsNWidgets(CategoryColor.values.length),
      );
    });

    testWidgets(
      'should initialize with first color when no initial color provided',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: ColorPickerListView(onColorSelected: (color) {}),
            ),
          ),
        );

        final firstColorItem = tester.widget<ColorPikerItem>(
          find.byType(ColorPikerItem).first,
        );
        expect(firstColorItem.isSelected, isTrue);
      },
    );

    testWidgets('should initialize with provided initial color', (
      tester,
    ) async {
      const initialColor = CategoryColor.defaultColor;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ColorPickerListView(
              initialColor: initialColor,
              onColorSelected: (color) {},
            ),
          ),
        ),
      );

      // Find the color items and check which one is selected
      final colorItems = tester
          .widgetList<ColorPikerItem>(find.byType(ColorPikerItem))
          .toList();

      final initialColorIndex = CategoryColor.values.indexOf(initialColor);
      expect(colorItems[initialColorIndex].isSelected, isTrue);

      // Other items should not be selected
      for (int i = 0; i < colorItems.length; i++) {
        if (i != initialColorIndex) {
          expect(colorItems[i].isSelected, isFalse);
        }
      }
    });

    testWidgets('should update selected color when item tapped', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ColorPickerListView(onColorSelected: (color) {}),
          ),
        ),
      );

      // Initially first color should be selected
      var colorItems = tester
          .widgetList<ColorPikerItem>(find.byType(ColorPikerItem))
          .toList();
      expect(colorItems[0].isSelected, isTrue);

      // Tap on second color item
      await tester.tap(find.byType(ColorPikerItem).at(1));
      await tester.pump();

      // Check that selection has changed
      colorItems = tester
          .widgetList<ColorPikerItem>(find.byType(ColorPikerItem))
          .toList();
      expect(colorItems[0].isSelected, isFalse);
      expect(colorItems[1].isSelected, isTrue);
    });

    testWidgets('should call onColorSelected when color changes', (
      tester,
    ) async {
      CategoryColor? selectedColor;
      final selectedColors = <CategoryColor>[];

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ColorPickerListView(
              onColorSelected: (color) {
                selectedColor = color;
                selectedColors.add(color);
              },
            ),
          ),
        ),
      );

      // Tap on second color
      await tester.tap(find.byType(ColorPikerItem).at(1));
      await tester.pump();

      // Verify callback was called with correct color
      expect(selectedColor, equals(CategoryColor.values[1]));
      expect(selectedColors.length, equals(1));
      expect(selectedColors.first, equals(CategoryColor.values[1]));

      // Tap on third color
      await tester.tap(find.byType(ColorPikerItem).at(2));
      await tester.pump();

      // Verify callback was called again
      expect(selectedColor, equals(CategoryColor.values[2]));
      expect(selectedColors.length, equals(2));
    });

    testWidgets('should not call onColorSelected when same color tapped', (
      tester,
    ) async {
      final selectedColors = <CategoryColor>[];

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ColorPickerListView(
              onColorSelected: (color) {
                selectedColors.add(color);
              },
            ),
          ),
        ),
      );

      // Tap on second color
      await tester.tap(find.byType(ColorPikerItem).at(1));
      await tester.pump();

      // Verify callback was called with correct color

      expect(selectedColors.length, equals(1));
      expect(selectedColors.first, equals(CategoryColor.values[1]));

      // Tap again on the same color
      await tester.tap(find.byType(ColorPikerItem).at(1));
      await tester.pump();

      // Verify callback was not called again
      expect(selectedColors.length, equals(1));
      expect(selectedColors.first, equals(CategoryColor.values[1]));
    });
  });
}
