import 'package:flutter/material.dart';

import 'package:todo_app/domain/models/task.dart';
import 'package:todo_app/features/category/ui/widgets/task_list_tile.dart';

class TaskListTileView extends StatelessWidget {
  final List<Task> tasks;
  final Function(Task) onTaskToggle;
  final Function(Task) onTaskLongPress;
  const TaskListTileView({
    super.key,
    required this.tasks,
    required this.onTaskToggle,
    required this.onTaskLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (tasks.isEmpty) {
      return Center(
        child: Text(
          'No tasks available',
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.onSurface,
          ),
        ),
      );
    }

    return ListView.separated(
      itemBuilder: (context, index) {
        final task = tasks[index];
        return TaskListTile(
          task: task,
          onTaskToggle: onTaskToggle,
          onTaskLongPress: onTaskLongPress,
        );
      },
      separatorBuilder: (context, index) => SizedBox(height: 8),
      itemCount: tasks.length,
    );
  }
}
