import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/core/enums/category_colors.dart';
import 'package:todo_app/domain/models/category.dart';
import 'package:todo_app/shared/widgets/bottom_sheets/category_form_bottom_sheet.dart';
import 'package:todo_app/shared/widgets/dialog/delete_dialog.dart';

import '../bloc/category_bloc.dart';

class CategoryActions {
  static Future<void> onDeleteCategory(
    BuildContext context,
    Category category,
  ) async {
    final shouldDelete = await showDeleteDialog(
      context: context,
      title: 'Delete Category',
      subtitle:
          'Are you sure you want to delete the category "${category.title}"? This action cannot be undone.',
    );
    if (shouldDelete == true && context.mounted) {
      final bloc = context.read<CategoryBloc>();
      final state = bloc.state;
      if (state is CategoryLoaded) {
        bloc.add(DeleteCategory(state.category.id!));
      }
    }
  }

  static Future<void> onEditCategory(
    BuildContext context,
    Category category,
  ) async {
    if (context.mounted) {
      final result = await CategoryFormBottomSheet.show(
        context: context,
        title: 'Change Category',
        subtitle: 'Change the name and color of your category',
        buttonLabel: 'Change',
        initialTitle: category.title,
        initialColor: CategoryColor.fromString(category.color),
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
  }
}
