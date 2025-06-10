import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:todo_app/domain/models/task.dart';

class TaskListTile extends StatelessWidget {
  const TaskListTile({
    super.key,
    required this.task,
    required this.onTaskToggle,
    required this.onTaskLongPress,
  });

  final Task task;
  final Function(Task p1) onTaskToggle;
  final Function(Task p1) onTaskLongPress;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final borderRadius = BorderRadius.circular(5);
    return Material(
      color: theme.colorScheme.surfaceContainerHighest,
      elevation: 2.5,
      shape: RoundedRectangleBorder(borderRadius: borderRadius),
      child: InkWell(
        onLongPress: () async {
          onTaskLongPress(task);
        },
        child: CheckboxListTile(
          shape: RoundedRectangleBorder(borderRadius: borderRadius),
          value: task.isCompleted,
          onChanged: (_) {
            onTaskToggle(task);
          },
          // Title
          title: Text(
            task.title,
            maxLines: 1,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurface,
              fontWeight: FontWeight.w600,
              decoration: task.isCompleted
                  ? TextDecoration.lineThrough
                  : TextDecoration.none,
            ),
            overflow: TextOverflow.ellipsis,
          ),
          //Subtitle and Created At
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: [
              //Subtitle
              Text(
                task.description,
                maxLines: 5,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(
                  decoration: task.isCompleted
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                ),
              ),

              //Created At
              Text(
                'Created at: ${DateFormat(' dd-MM-yyyy  HH:mm').format(task.createdAt)}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
