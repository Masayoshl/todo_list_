import 'package:flutter/material.dart';

import 'package:todo_app/core/enums/category_colors.dart';
import 'package:todo_app/domain/models/category.dart';
import 'package:todo_app/features/home/ui/utils/home_actions.dart';

import 'package:todo_app/features/home/ui/widget/category_list_tile.dart';

class CategoryListTileView extends StatelessWidget {
  const CategoryListTileView({super.key, required this.categories});

  final List<Category> categories;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(4),
      physics: const BouncingScrollPhysics(),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final category = categories[index];
        return CategoryListTile(
          label: category.title,
          categoryColor: CategoryColor.fromString(category.color).color,
          onTap: () => HomeActions.onCategoryTap(context, category.id!),
          onLongPress: () => HomeActions.onCategoryLongPress(context, category),
        );
      },
    );
  }
}
