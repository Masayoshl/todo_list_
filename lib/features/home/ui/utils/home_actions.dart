import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/core/enums/category_colors.dart';
import 'package:todo_app/domain/models/category.dart';
import 'package:todo_app/features/home/ui/bloc/home_bloc.dart';
import 'package:todo_app/shared/models/ui/category_form_config.dart';
import 'package:todo_app/shared/models/ui/delete_dialog_config.dart';
import 'package:todo_app/shared/models/ui/settings_config.dart';

import 'package:todo_app/shared/widgets/bottom_sheets/category_form_bottom_sheet.dart';
import 'package:todo_app/shared/widgets/bottom_sheets/settings_bottom_sheet.dart';
import 'package:todo_app/shared/widgets/dialog/delete_dialog.dart';

/// Типы для результатов форм
typedef CategoryFormResult = ({String title, CategoryColor color});

class HomeActions {
  HomeActions._();

  /// Creating a new category
  static Future<void> createCategory(BuildContext context) async {
    if (!context.mounted) return;

    final newCategoryData = await _showCategoryForm(
      context: context,
      config: const CategoryFormConfig.create(),
    );

    if (newCategoryData != null && context.mounted) {
      context.read<HomeBloc>().add(
        AddCategory(newCategoryData.title, newCategoryData.color),
      );
    }
  }

  /// Navigating to the category screen
  static Future<void> onCategoryTap(
    BuildContext context,
    int categoryId,
  ) async {
    await Navigator.pushNamed(context, '/category', arguments: categoryId);
    if (context.mounted) {
      context.read<HomeBloc>().add(LoadCategories());
    }
  }

  /// Handling the long press on the category
  static Future<void> onCategoryLongPress(
    BuildContext context,
    Category category,
  ) async {
    if (!context.mounted) return;

    const config = SettingsConfig.category();

    await SettingsBottomSheet.show(
      context: context,
      title: config.title,
      editLabel: config.editLabel,
      deleteLabel: config.deleteLabel,
      onEdit: () => _editCategory(context, category),
      onDelete: () => _deleteCategory(context, category),
    );
  }

  /// Editing a category
  static Future<void> _editCategory(
    BuildContext context,
    Category category,
  ) async {
    if (!context.mounted) return;

    final result = await _showCategoryForm(
      context: context,
      config: CategoryFormConfig.edit(category),
    );

    if (result != null && context.mounted) {
      final bloc = context.read<HomeBloc>();
      final state = bloc.state;

      if (state is HomeLoaded) {
        final updatedCategory = state.categories
            .firstWhere((c) => c.id == category.id)
            .copyWith(title: result.title, color: result.color.name);

        bloc.add(UpdateCategory(updatedCategory));
      }
    }
  }

  /// Удаление категории
  static Future<void> _deleteCategory(
    BuildContext context,
    Category category,
  ) async {
    if (!context.mounted) return;

    final config = DeleteDialogConfig.category(category.title);

    final shouldDelete = await showDeleteDialog(
      context: context,
      title: config.title,
      subtitle: config.subtitle,
    );

    if (shouldDelete == true && context.mounted) {
      final bloc = context.read<HomeBloc>();
      final state = bloc.state;

      if (state is HomeLoaded) {
        bloc.add(DeleteCategory(category.id!));
      }
    }
  }

  /// Displaying the category form
  static Future<CategoryFormResult?> _showCategoryForm({
    required BuildContext context,
    required CategoryFormConfig config,
  }) async {
    if (!context.mounted) return null;

    return CategoryFormBottomSheet.show(
      context: context,
      title: config.title,
      subtitle: config.subtitle,
      buttonLabel: config.buttonLabel,
      initialTitle: config.initialTitle,
      initialColor: config.initialColor,
    );
  }
}
