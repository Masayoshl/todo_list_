import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/core/enums/category_colors.dart';
import 'package:todo_app/shared/widgets/bottom_sheets/category_form_bottom_sheet.dart';
import 'package:todo_app/shared/widgets/bottom_sheets/task_form_bottom_sheet.dart';
import 'package:todo_app/shared/widgets/color_piker/color_piker_list_view.dart';

void main() {
  // Тест для сравнения поведения двух форм
  testWidgets('DEBUG: Compare TaskForm vs CategoryForm focus behavior', (
    tester,
  ) async {
    print('=== TESTING CATEGORY FORM ===');

    // Тест CategoryForm
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                await CategoryFormBottomSheet.show(
                  context: context,
                  title: 'Test Category',
                  subtitle: 'Test Subtitle',
                  buttonLabel: 'Save',
                  initialTitle: 'Test',
                  initialColor: CategoryColor.defaultColor,
                );
              },
              child: const Text('Show Category Form'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Show Category Form'));
    await tester.pumpAndSettle();

    // Фокусируем поле в CategoryForm
    await tester.tap(find.byType(TextFormField));
    await tester.pump();
    print(
      'CategoryForm - After focus: ${FocusScope.of(tester.element(find.byType(Form))).hasFocus}',
    );

    // Тап по GestureDetector в CategoryForm
    await tester.tap(find.byKey(const ValueKey('CategoryFormGestureDetector')));
    await tester.pump();
    print(
      'CategoryForm - After unfocus: ${FocusScope.of(tester.element(find.byType(Form))).hasFocus}',
    );

    // Закрываем CategoryForm
    await tester.tapAt(const Offset(200, 50));
    await tester.pumpAndSettle();

    print('=== TESTING TASK FORM ===');

    // Теперь тест TaskForm
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () async {
                await TaskFormBottomSheet.show(
                  context: context,
                  title: 'Test Task',
                  subtitle: 'Test Subtitle',
                  buttonLabel: 'Save',
                  initialTitle: 'Test',
                  initialDescription: 'Test Description',
                );
              },
              child: const Text('Show Task Form'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Show Task Form'));
    await tester.pumpAndSettle();

    // Фокусируем поле в TaskForm
    await tester.tap(find.byType(TextFormField).first);
    await tester.pump();
    print(
      'TaskForm - After focus: ${FocusScope.of(tester.element(find.byType(Form))).hasFocus}',
    );

    // Тап по GestureDetector в TaskForm
    await tester.tap(find.byKey(const ValueKey('TaskFormGestureDetector')));
    await tester.pump();
    print(
      'TaskForm - After unfocus: ${FocusScope.of(tester.element(find.byType(Form))).hasFocus}',
    );

    expect(true, isTrue);
  });

  // Проверим структурные различия
  testWidgets('DEBUG: Compare widget structures', (tester) async {
    print('=== ANALYZING WIDGET STRUCTURES ===');

    // CategoryForm structure
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => CategoryFormBottomSheet.show(
                context: context,
                title: 'Test',
                subtitle: 'Test',
                buttonLabel: 'Save',
                initialTitle: 'Test',
                initialColor: CategoryColor.defaultColor,
              ),
              child: const Text('Show Category Form'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Show Category Form'));
    await tester.pumpAndSettle();

    print('CategoryForm widgets:');
    print(
      '- TextFormField count: ${find.byType(TextFormField).evaluate().length}',
    );
    print(
      '- GestureDetector count: ${find.byType(GestureDetector).evaluate().length}',
    );
    print(
      '- ColorPickerListView count: ${find.byType(ColorPickerListView).evaluate().length}',
    );

    // Найти и проанализировать GestureDetector
    final categoryGD = tester.widget<GestureDetector>(
      find.byKey(const ValueKey('CategoryFormGestureDetector')),
    );
    print('- CategoryForm GD behavior: ${categoryGD.behavior}');

    await tester.tapAt(const Offset(200, 50));
    await tester.pumpAndSettle();

    // TaskForm structure
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => TaskFormBottomSheet.show(
                context: context,
                title: 'Test',
                subtitle: 'Test',
                buttonLabel: 'Save',
                initialTitle: 'Test',
                initialDescription: 'Test',
              ),
              child: const Text('Show Task Form'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Show Task Form'));
    await tester.pumpAndSettle();

    print('TaskForm widgets:');
    print(
      '- TextFormField count: ${find.byType(TextFormField).evaluate().length}',
    );
    print(
      '- GestureDetector count: ${find.byType(GestureDetector).evaluate().length}',
    );

    // Найти и проанализировать GestureDetector
    final taskGD = tester.widget<GestureDetector>(
      find.byKey(const ValueKey('TaskFormGestureDetector')),
    );
    print('- TaskForm GD behavior: ${taskGD.behavior}');

    expect(true, isTrue);
  });

  // Проверим поведение с одним полем в TaskForm
  testWidgets('DEBUG: Test TaskForm with single field focus', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => TaskFormBottomSheet.show(
                context: context,
                title: 'Test',
                subtitle: 'Test',
                buttonLabel: 'Save',
                initialTitle: 'Test',
                initialDescription: 'Test',
              ),
              child: const Text('Show Task Form'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Show Task Form'));
    await tester.pumpAndSettle();

    print('=== TESTING DIFFERENT FIELDS IN TASKFORM ===');

    // Тест с первым полем (Title)
    await tester.tap(find.byType(TextFormField).first);
    await tester.pump();
    print(
      'After focusing FIRST field: ${FocusScope.of(tester.element(find.byType(Form))).hasFocus}',
    );

    await tester.tap(find.byKey(const ValueKey('TaskFormGestureDetector')));
    await tester.pump();
    print(
      'After unfocus from FIRST field: ${FocusScope.of(tester.element(find.byType(Form))).hasFocus}',
    );

    // Тест со вторым полем (Description)
    await tester.tap(find.byType(TextFormField).last);
    await tester.pump();
    print(
      'After focusing LAST field: ${FocusScope.of(tester.element(find.byType(Form))).hasFocus}',
    );

    await tester.tap(find.byKey(const ValueKey('TaskFormGestureDetector')));
    await tester.pump();
    print(
      'After unfocus from LAST field: ${FocusScope.of(tester.element(find.byType(Form))).hasFocus}',
    );

    expect(true, isTrue);
  });
}
