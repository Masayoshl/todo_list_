import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/core/enums/category_colors.dart';

void main() {
  test('CategoryColor toJson/fromString works correctly', () {
    for (final color in CategoryColor.values) {
      final json = color.toJson();
      final restored = CategoryColor.fromString(json);
      expect(restored, equals(color));
    }
  });
  test('fromString returns correct color', () {
    expect(CategoryColor.fromString('blue'), CategoryColor.blue);
    expect(CategoryColor.fromString('red'), CategoryColor.red);
    expect(CategoryColor.fromString('green'), CategoryColor.green);
  });

  test('fromString returns first value if color is not found', () {
    expect(CategoryColor.fromString('not_a_color'), CategoryColor.values.first);
  });
}
