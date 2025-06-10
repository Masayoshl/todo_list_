import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/shared/widgets/fields/title_field.dart';

void main() {
  group('TitleField', () {
    late TextEditingController controller;

    setUp(() {
      controller = TextEditingController();
    });
    tearDown(() {
      controller.dispose();
    });

    testWidgets('should display correctly with initial state', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(body: TitleField(titleController: controller)),
        ),
      );

      expect(find.byType(TextFormField), findsOneWidget);

      expect(find.text('Title'), findsOneWidget);

      expect(find.text('Enter task title'), findsOneWidget);
    });

    testWidgets('should display initial value from controller', (tester) async {
      controller.text = 'Initial Title';

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(body: TitleField(titleController: controller)),
        ),
      );

      expect(find.text('Initial Title'), findsOneWidget);

      expect(controller.text, equals('Initial Title'));
    });

    testWidgets('should update controller when text is entered', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(body: TitleField(titleController: controller)),
        ),
      );

      await tester.enterText(find.byType(TextFormField), 'New Title');

      expect(controller.text, equals('New Title'));
    });

    group('Validation', () {
      Widget buildTestWidget() {
        return MaterialApp(
          home: Scaffold(
            body: Form(child: TitleField(titleController: controller)),
          ),
        );
      }

      testWidgets('should return error for null value', (tester) async {
        await tester.pumpWidget(buildTestWidget());

        final textField = tester.widget<TextFormField>(
          find.byType(TextFormField),
        );
        final validator = textField.validator!;

        expect(validator(null), equals('Title can\'t be empty'));
      });

      testWidgets('should return error for empty string', (tester) async {
        await tester.pumpWidget(buildTestWidget());

        final textField = tester.widget<TextFormField>(
          find.byType(TextFormField),
        );
        final validator = textField.validator!;

        expect(validator(''), equals('Title can\'t be empty'));
      });

      testWidgets('should return error for whitespace only', (tester) async {
        await tester.pumpWidget(buildTestWidget());

        final textField = tester.widget<TextFormField>(
          find.byType(TextFormField),
        );
        final validator = textField.validator!;

        expect(validator('   '), equals('Title can\'t be empty'));

        expect(validator('\t\n'), equals('Title can\'t be empty'));
      });

      testWidgets('should return error for title shorter than 3 characters', (
        tester,
      ) async {
        await tester.pumpWidget(buildTestWidget());

        final textField = tester.widget<TextFormField>(
          find.byType(TextFormField),
        );
        final validator = textField.validator!;

        expect(validator('a'), equals('Title is too short'));

        expect(validator('ab'), equals('Title is too short'));

        expect(validator('  a  '), equals('Title is too short'));
      });

      testWidgets('should return null for valid titles', (tester) async {
        await tester.pumpWidget(buildTestWidget());

        final textField = tester.widget<TextFormField>(
          find.byType(TextFormField),
        );
        final validator = textField.validator!;

        expect(validator('abc'), isNull);

        expect(validator('Valid Title'), isNull);

        expect(validator('  Valid Title  '), isNull);

        expect(validator('a' * 32), isNull);
      });

      testWidgets('should validate when form is validated', (tester) async {
        final formKey = GlobalKey<FormState>();

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: Form(
                key: formKey,
                child: TitleField(titleController: controller),
              ),
            ),
          ),
        );

        // Enter invalid text
        await tester.enterText(find.byType(TextFormField), 'ab');

        // Trigger validation
        expect(formKey.currentState!.validate(), isFalse);

        await tester.pump();

        // Should show error message
        expect(find.text('Title is too short'), findsOneWidget);
      });

      testWidgets('should clear error when valid text is entered', (
        tester,
      ) async {
        final formKey = GlobalKey<FormState>();

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: Form(
                key: formKey,
                child: TitleField(titleController: controller),
              ),
            ),
          ),
        );

        // Enter invalid text and validate
        await tester.enterText(find.byType(TextFormField), 'ab');

        formKey.currentState!.validate();

        await tester.pump();

        // Error should be visible
        expect(find.text('Title is too short'), findsOneWidget);

        // Enter valid text and validate
        await tester.enterText(find.byType(TextFormField), 'Valid Title');

        formKey.currentState!.validate();

        await tester.pump();

        // Error should be gone
        expect(find.text('Title is too short'), findsNothing);
      });
    });

    group('Edge Cases', () {
      testWidgets('should handle maximum length input', (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(body: TitleField(titleController: controller)),
          ),
        );

        final maxLengthText = 'a' * 33;
        await tester.enterText(find.byType(TextFormField), maxLengthText);

        expect(controller.text.length, equals(32));
      });

      testWidgets('should handle special characters', (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: Form(child: TitleField(titleController: controller)),
            ),
          ),
        );

        const specialCharsTitle = '!@#\$%^&*()';
        await tester.enterText(find.byType(TextFormField), specialCharsTitle);

        final textField = tester.widget<TextFormField>(
          find.byType(TextFormField),
        );
        final validator = textField.validator!;

        expect(validator(specialCharsTitle), isNull);
        expect(controller.text, equals(specialCharsTitle));
      });

      testWidgets('should handle unicode characters', (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: Form(child: TitleField(titleController: controller)),
            ),
          ),
        );

        const unicodeTitle = '🎯 Задача 测试';
        await tester.enterText(find.byType(TextFormField), unicodeTitle);

        final textField = tester.widget<TextFormField>(
          find.byType(TextFormField),
        );
        final validator = textField.validator!;

        expect(validator(unicodeTitle), isNull);
        expect(controller.text, equals(unicodeTitle));
      });
    });
  });
}
