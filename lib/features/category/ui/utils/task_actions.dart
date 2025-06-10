import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/domain/models/category.dart';
import 'package:todo_app/domain/models/task.dart';
import 'package:todo_app/features/category/ui/bloc/category_bloc.dart';
import 'package:todo_app/shared/models/ui/delete_dialog_config.dart';
import 'package:todo_app/shared/models/ui/settings_config.dart';
import 'package:todo_app/shared/models/ui/task_form_config.dart';

import 'package:todo_app/shared/widgets/bottom_sheets/settings_bottom_sheet.dart';
import 'package:todo_app/shared/widgets/bottom_sheets/task_form_bottom_sheet.dart';
import 'package:todo_app/shared/widgets/dialog/delete_dialog.dart';

typedef TaskFormResult = ({String title, String? description});

class TaskActions {
  TaskActions._();

  static Future<void> createTask(
    BuildContext context,
    Category category,
  ) async {
    if (!context.mounted) return;

    final newTask = await _showTaskForm(
      context: context,
      config: const TaskFormConfig.create(),
    );

    if (newTask != null && context.mounted) {
      context.read<CategoryBloc>().add(
        AddTask(
          taskTitle: newTask.title,
          taskDescription: newTask.description,
          categoryId: category.id!,
        ),
      );
    }
  }

  static Future<void> onTaskLongPress(BuildContext context, Task task) async {
    if (!context.mounted) return;

    const config = SettingsConfig.task();

    await SettingsBottomSheet.show(
      context: context,
      title: config.title,
      editLabel: config.editLabel,
      deleteLabel: config.deleteLabel,
      onEdit: () => _editTask(context, task),
      onDelete: () => _deleteTask(context, task),
    );
  }

  static Future<void> _editTask(BuildContext context, Task task) async {
    if (!context.mounted) return;

    final updatedTaskForm = await _showTaskForm(
      context: context,
      config: TaskFormConfig.edit(task),
    );

    if (updatedTaskForm != null && context.mounted) {
      final updatedTask = task.copyWith(
        title: updatedTaskForm.title,
        description: updatedTaskForm.description,
      );

      context.read<CategoryBloc>().add(UpdateTask(updatedTask));
    }
  }

  static Future<void> _deleteTask(BuildContext context, Task task) async {
    if (!context.mounted) return;

    const config = DeleteDialogConfig.task();

    final shouldDelete = await showDeleteDialog(
      context: context,
      title: config.title,
      subtitle: config.subtitle,
    );

    if (shouldDelete == true && context.mounted) {
      context.read<CategoryBloc>().add(DeleteTask(task));
    }
  }

  static Future<TaskFormResult?> _showTaskForm({
    required BuildContext context,
    required TaskFormConfig config,
  }) async {
    if (!context.mounted) return null;

    return TaskFormBottomSheet.show(
      context: context,
      title: config.title,
      subtitle: config.subtitle,
      buttonLabel: config.buttonLabel,
      initialTitle: config.initialTitle,
      initialDescription: config.initialDescription,
    );
  }
}
