import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/core/enums/category_colors.dart';
import 'package:todo_app/domain/models/category.dart';
import 'package:todo_app/shared/models/ui/category_form_config.dart';
import 'package:todo_app/shared/models/ui/delete_dialog_config.dart';
import 'package:todo_app/shared/models/ui/settings_config.dart';
import 'package:todo_app/shared/widgets/bottom_sheets/category_form_bottom_sheet.dart';
import 'package:todo_app/shared/widgets/bottom_sheets/settings_bottom_sheet.dart';
import 'package:todo_app/shared/widgets/dialog/delete_dialog.dart';

import '../bloc/category_bloc.dart';

typedef CategoryFormResult = ({String title, CategoryColor color});

class CategoryActions {
  CategoryActions._();

  /// Handling the category settings press
  static Future<void> onCategorySettingsPressed(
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
      final bloc = context.read<CategoryBloc>();
      final state = bloc.state;

      if (state is CategoryLoaded) {
        final updatedCategory = state.category.copyWith(
          title: result.title,
          color: result.color.name,
        );

        bloc.add(UpdateCategory(updatedCategory));
      }
    }
  }

  /// Deleting a category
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
      final bloc = context.read<CategoryBloc>();
      final state = bloc.state;

      if (state is CategoryLoaded) {
        bloc.add(DeleteCategory(state.category.id!));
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
