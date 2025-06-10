import 'package:todo_app/core/enums/category_colors.dart';
import 'package:todo_app/domain/models/category.dart';

class CategoryFormConfig {
  final String title;
  final String subtitle;
  final String buttonLabel;
  final String initialTitle;
  final CategoryColor initialColor;

  /// Configuration for creating a category
  const CategoryFormConfig.create()
    : title = 'New Category',
      subtitle = 'Create a new category to organize your tasks.',
      buttonLabel = 'Create',
      initialTitle = '',
      initialColor = CategoryColor.defaultColor;

  /// Configuration for editing a category
  CategoryFormConfig.edit(Category category)
    : title = 'Change Category',
      subtitle = 'Change the name and color of your category',
      buttonLabel = 'Change',
      initialTitle = category.title,
      initialColor = CategoryColor.fromString(category.color);
}
