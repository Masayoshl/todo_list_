import 'package:todo_app/domain/models/task.dart';

class TaskFormConfig {
  final String title;
  final String subtitle;
  final String buttonLabel;
  final String initialTitle;
  final String initialDescription;

  /// Configuration for creating a task
  const TaskFormConfig.create()
    : title = 'New Task',
      subtitle = 'Create a new task to keep track of your to-dos.',
      buttonLabel = 'Create',
      initialTitle = '',
      initialDescription = '';

  /// Configuration for editing a task
  TaskFormConfig.edit(Task task)
    : title = 'Edit Task',
      subtitle = 'Change the task details',
      buttonLabel = 'Update',
      initialTitle = task.title,
      initialDescription = task.description;
}
