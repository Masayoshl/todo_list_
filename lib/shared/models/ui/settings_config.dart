class SettingsConfig {
  final String title;
  final String editLabel;
  final String deleteLabel;

  /// Configuration for task settings
  const SettingsConfig.task()
    : title = 'Task Settings',
      editLabel = 'Edit Task',
      deleteLabel = 'Delete Task';

  /// Configuration for category settings
  const SettingsConfig.category()
    : title = 'Category Settings',
      editLabel = 'Edit Category',
      deleteLabel = 'Delete Category';
}
