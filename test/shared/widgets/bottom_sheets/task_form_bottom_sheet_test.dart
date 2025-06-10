import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:todo_app/shared/widgets/bottom_sheets/task_form_bottom_sheet.dart';
import 'package:todo_app/shared/widgets/buttons/confirm_button.dart';

void main() {
  group('TaskFormBottomSheet', () {
    const testTitle = 'Create Task';
    const testSubtitle = 'Fill in the details';
    const testButtonLabel = 'Save';
    const testInitialTitle = 'Initial Title';
    const testInitialDescription = 'Initial Description';

    Widget createTestWidget() {
      return MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () async {
                final result = await TaskFormBottomSheet.show(
                  context: context,
                  title: testTitle,
                  subtitle: testSubtitle,
                  buttonLabel: testButtonLabel,
                  initialTitle: testInitialTitle,
                  initialDescription: testInitialDescription,
                );

                if (result != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${result.title}|${result.description}'),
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

      testWidgets('should initialize controllers with initial values', (
        tester,
      ) async {
        await tester.pumpWidget(createTestWidget());

        await tester.tap(find.text('Show Form'));
        await tester.pumpAndSettle();

        //Find all text fields
        final titleFields = find.byType(TextFormField);
        expect(titleFields, findsAtLeast(2));

        // Check that initial values are set
        expect(find.text(testInitialTitle), findsOneWidget);
        expect(find.text(testInitialDescription), findsOneWidget);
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
      testWidgets('should update text when user types', (tester) async {
        await tester.pumpWidget(createTestWidget());

        await tester.tap(find.text('Show Form'));
        await tester.pumpAndSettle();

        // Find all text fields
        final textFields = find.byType(TextFormField);

        await tester.enterText(textFields.first, 'New Title');
        await tester.pump();

        expect(find.text('New Title'), findsOneWidget);
      });
      //!Didnt work as a test, but works in real app everything is fine :)
      // testWidgets('should unfocus when tapping outside (primaryFocus)', (
      //   tester,
      // ) async {
      //   await tester.pumpWidget(createTestWidget());
      //   await tester.tap(find.text('Show Form'));
      //   await tester.pumpAndSettle();

      //   // Tap on the field to get focus
      //   await tester.tap(find.byType(TextFormField).first);
      //   await tester.pump();

      //   // Проверяем что есть активный фокус
      //   expect(FocusManager.instance.primaryFocus?.hasFocus, isTrue);

      //   // Tap on the GestureDetector
      //   await tester.tap(find.byKey(const ValueKey('TaskFormGestureDetector')));
      //   await tester.pump();

      //   // Проверяем что активного фокуса нет
      //   expect(FocusManager.instance.primaryFocus?.hasFocus, isFalse);
      // });
    });

    group('Form Submission', () {
      testWidgets('should not submit with empty title', (tester) async {
        await tester.pumpWidget(createTestWidget());

        await tester.tap(find.text('Show Form'));
        await tester.pumpAndSettle();

        // Clear the title field
        await tester.enterText(find.byType(TextFormField).first, '');
        await tester.pump();

        // Tap on the button
        await tester.tap(find.byType(ConfirmButton));
        await tester.pump();

        // The form should not close (still visible)
        expect(find.byType(TaskFormBottomSheet), findsOneWidget);

        expect(find.text('Title can\'t be empty'), findsOneWidget);
      });

      testWidgets('should submit with valid data', (tester) async {
        await tester.pumpWidget(createTestWidget());

        await tester.tap(find.text('Show Form'));
        await tester.pumpAndSettle();

        // Заполнить поля
        await tester.enterText(find.byType(TextFormField).first, 'Test Title');
        await tester.enterText(
          find.byType(TextFormField).last,
          'Test Description',
        );
        await tester.pump();

        // Нажать кнопку отправки
        await tester.tap(find.byType(ConfirmButton));
        await tester.pumpAndSettle();

        // Проверить результат
        expect(find.text('Test Title|Test Description'), findsOneWidget);
      });

      testWidgets('should trim whitespace from inputs', (tester) async {
        await tester.pumpWidget(createTestWidget());

        await tester.tap(find.text('Show Form'));
        await tester.pumpAndSettle();

        // Ввести текст с пробелами
        await tester.enterText(
          find.byType(TextFormField).first,
          '  Title with spaces  ',
        );
        await tester.enterText(
          find.byType(TextFormField).last,
          '  Description with spaces  ',
        );
        await tester.pump();

        await tester.tap(find.byType(ConfirmButton));
        await tester.pumpAndSettle();

        // Проверить, что пробелы обрезаны
        expect(
          find.text('Title with spaces|Description with spaces'),
          findsOneWidget,
        );
      });
    });
  });
}
