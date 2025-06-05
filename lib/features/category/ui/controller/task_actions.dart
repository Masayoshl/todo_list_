import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/domain/models/category.dart';
import 'package:todo_app/domain/models/task.dart';
import 'package:todo_app/features/category/ui/bloc/category_bloc.dart';
import 'package:todo_app/shared/widgets/bottom_sheets/settings_bottom_sheet.dart';
import 'package:todo_app/shared/widgets/bottom_sheets/task_form_bottom_sheet.dart';
import 'package:todo_app/shared/widgets/dialog/delete_dialog.dart';

class TaskActions {
  static Future<void> onAddTaskPressed(
    BuildContext context,
    Category category,
  ) async {
    final newTask = await TaskFormBottomSheet.show(
      context: context,
      title: 'New Task',
      subtitle: 'Create a new task to keep track of your to-dos.',
      buttonLabel: 'Create',
    );
    if (newTask != null && context.mounted) {
      context.read<CategoryBloc>().add(
        AddTask(newTask.title, newTask.description, category.id!),
      );
    }
  }

  static Future<void> onTaskLongPress(BuildContext context, Task task) async {
    await SettingsBottomSheet.show(
      context: context,
      title: 'Task Settings',
      editLabel: 'Edit Task',
      deleteLabel: 'Delete Task',
      onEdit: () async {
        if (context.mounted) {
          final result = await TaskFormBottomSheet.show(
            context: context,
            title: 'Edit Task',
            subtitle: 'Change the task details',
            buttonLabel: 'Update',
            initialTitle: task.title,
            initialDescription: task.description,
          );

          if (result != null && context.mounted) {
            final updatedTask = task.copyWith(
              title: result.title,
              description: result.description,
            );

            context.read<CategoryBloc>().add(UpdateTask(updatedTask));
          }
        }
      },
      onDelete: () async {
        {
          if (context.mounted) {
            final shouldDelete = await showDeleteDialog(
              context: context,
              title: 'Delete Task',
              subtitle: 'Are you sure you want to delete this task?',
            );

            if (shouldDelete == true && context.mounted) {
              context.read<CategoryBloc>().add(DeleteTask(task));
            }
          }
        }
      },
    );
  }
}
