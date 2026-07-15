import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/core/enums/category_colors.dart';
import 'package:todo_app/shared/widgets/bottom_sheets/category_form_bottom_sheet.dart';
import 'package:todo_app/shared/widgets/buttons/confirm_button.dart';
import 'package:todo_app/shared/widgets/color_picker/color_picker_item.dart';
import 'package:todo_app/shared/widgets/color_picker/color_picker_list_view.dart';

void main() {
  group('CategoryFormBottomSheet', () {
    const testTitle = 'Create Category';
    const testSubtitle = 'Choose name and color';
    const testButtonLabel = 'Save';
    const testInitialTitle = 'Work';
    const testInitialColor = CategoryColor.defaultColor;

    Widget createTestWidget() {
      return MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                final result = await CategoryFormBottomSheet.show(
                  context: context,
                  title: testTitle,
                  subtitle: testSubtitle,
                  buttonLabel: testButtonLabel,
                  initialTitle: testInitialTitle,
                  initialColor: testInitialColor,
                );

                if (result != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${result.title}|${result.color.name}'),
                    ),
                  );
                }
              },
              child: const Text('Show Form'),
            ),
          ),
        ),
      );
    }

    group('Widget Initialization', () {
      testWidgets('should display all provided text content', (tester) async {
        await tester.pumpWidget(createTestWidget());

        await tester.tap(find.text('Show Form'));
        await tester.pumpAndSettle();

        expect(find.text(testTitle), findsOneWidget);
        expect(find.text(testSubtitle), findsOneWidget);
        expect(find.text(testButtonLabel), findsOneWidget);
      });

      testWidgets('should initialize controller with initial title', (
        tester,
      ) async {
        await tester.pumpWidget(createTestWidget());

        await tester.tap(find.text('Show Form'));
        await tester.pumpAndSettle();

        // Check that title field is initialized
        expect(find.text(testInitialTitle), findsOneWidget);
        expect(find.byType(TextFormField), findsOneWidget);
      });

      testWidgets('should initialize color picker with initial color', (
        tester,
      ) async {
        await tester.pumpWidget(createTestWidget());

        await tester.tap(find.text('Show Form'));
        await tester.pumpAndSettle();

        // Check that color picker is present
        expect(find.byType(ColorPickerListView), findsOneWidget);
      });

      testWidgets('should create form with valid key', (tester) async {
        await tester.pumpWidget(createTestWidget());

        await tester.tap(find.text('Show Form'));
        await tester.pumpAndSettle();

        expect(find.byType(Form), findsOneWidget);

        final form = tester.widget<Form>(find.byType(Form));
        expect(form.key, isNotNull);
      });
    });

    group('Form Interaction', () {
      testWidgets('should update title when user types', (tester) async {
        await tester.pumpWidget(createTestWidget());

        await tester.tap(find.text('Show Form'));
        await tester.pumpAndSettle();

        await tester.enterText(find.byType(TextFormField), 'New Category');
        await tester.pump();

        expect(find.text('New Category'), findsOneWidget);
      });

      testWidgets('should unfocus when tapping outside', (tester) async {
        await tester.pumpWidget(createTestWidget());
        await tester.tap(find.text('Show Form'));
        await tester.pumpAndSettle();

        // Tap on the field to get focus
        await tester.tap(find.byType(TextFormField));
        await tester.pump();

        // Tap on the empty place (GestureDetector)
        await tester.tap(find.byKey(ValueKey('CategoryFormGestureDetector')));
        await tester.pump();

        // Check that the focus is removed
        expect(
          FocusScope.of(tester.element(find.byType(Form))).hasFocus,
          isFalse,
        );
      });
    });

    group('Color Selection', () {
      testWidgets('should change selected color when color is tapped', (
        tester,
      ) async {
        await tester.pumpWidget(createTestWidget());

        await tester.tap(find.text('Show Form'));
        await tester.pumpAndSettle();

        // Find color picker
        expect(find.byType(ColorPickerListView), findsOneWidget);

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
    });

    group('Form Submission', () {
      testWidgets('should not submit with empty title', (tester) async {
        await tester.pumpWidget(createTestWidget());

        await tester.tap(find.text('Show Form'));
        await tester.pumpAndSettle();

        // Clear the title field
        await tester.enterText(find.byType(TextFormField), '');
        await tester.pump();

        // Tap on the submit button
        await tester.tap(find.byType(ConfirmButton));
        await tester.pump();

        // The form should not close (still visible)
        expect(find.byType(CategoryFormBottomSheet), findsOneWidget);

        // Should show validation error
        expect(find.text('Title can\'t be empty'), findsOneWidget);
      });

      testWidgets('should submit with valid data', (tester) async {
        await tester.pumpWidget(createTestWidget());

        await tester.tap(find.text('Show Form'));
        await tester.pumpAndSettle();

        // Fill the title field
        await tester.enterText(find.byType(TextFormField), 'Test Category');
        await tester.pump();

        // Submit the form
        await tester.tap(find.byType(ConfirmButton));
        await tester.pumpAndSettle();

        // Check the result (title and initial color)
        expect(
          find.text('Test Category|${testInitialColor.name}'),
          findsOneWidget,
        );
      });

      testWidgets('should trim whitespace from title input', (tester) async {
        await tester.pumpWidget(createTestWidget());

        await tester.tap(find.text('Show Form'));
        await tester.pumpAndSettle();

        // Enter title with spaces
        await tester.enterText(
          find.byType(TextFormField),
          '  Category with spaces  ',
        );
        await tester.pump();

        await tester.tap(find.byType(ConfirmButton));
        await tester.pumpAndSettle();

        // Check that spaces are trimmed
        expect(
          find.text('Category with spaces|${testInitialColor.name}'),
          findsOneWidget,
        );
      });

      testWidgets('should submit with current selected color', (tester) async {
        await tester.pumpWidget(createTestWidget());

        await tester.tap(find.text('Show Form'));
        await tester.pumpAndSettle();

        // Fill valid title
        await tester.enterText(find.byType(TextFormField), 'Test Category');
        await tester.pump();

        // Submit (should use initial color since we don't change it)
        await tester.tap(find.byType(ConfirmButton));
        await tester.pumpAndSettle();

        // Check result contains the initial color
        expect(
          find.text('Test Category|${testInitialColor.name}'),
          findsOneWidget,
        );
      });
    });

    group('Static show method', () {
      testWidgets('should pass all parameters correctly', (tester) async {
        const customTitle = 'Custom Title';
        const customSubtitle = 'Custom Subtitle';
        const customButton = 'Custom Button';
        const customInitialTitle = 'Custom Initial';
        const customInitialColor = CategoryColor.red;

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: Builder(
                builder: (context) => ElevatedButton(
                  onPressed: () => CategoryFormBottomSheet.show(
                    context: context,
                    title: customTitle,
                    subtitle: customSubtitle,
                    buttonLabel: customButton,
                    initialTitle: customInitialTitle,
                    initialColor: customInitialColor,
                  ),
                  child: const Text('Show Custom Form'),
                ),
              ),
            ),
          ),
        );

        await tester.tap(find.text('Show Custom Form'));
        await tester.pumpAndSettle();

        expect(find.text(customTitle), findsOneWidget);
        expect(find.text(customSubtitle), findsOneWidget);
        expect(find.text(customButton), findsOneWidget);
        expect(find.text(customInitialTitle), findsOneWidget);
      });

      testWidgets('should return null when dismissed', (tester) async {
        bool? resultReceived;

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: Builder(
                builder: (context) => ElevatedButton(
                  onPressed: () async {
                    final result = await CategoryFormBottomSheet.show(
                      context: context,
                      title: testTitle,
                      subtitle: testSubtitle,
                      buttonLabel: testButtonLabel,
                      initialTitle: testInitialTitle,
                      initialColor: testInitialColor,
                    );
                    resultReceived = result == null;
                  },
                  child: const Text('Show Form'),
                ),
              ),
            ),
          ),
        );

        await tester.tap(find.text('Show Form'));
        await tester.pumpAndSettle();

        // Dismiss by tapping outside (top area)
        await tester.tapAt(const Offset(200, 50));
        await tester.pumpAndSettle();

        expect(resultReceived, isTrue);
      });
    });
  });
}
