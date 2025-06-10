class DeleteDialogConfig {
  final String title;
  final String subtitle;

  /// Configuration for deleting a task
  const DeleteDialogConfig.task()
    : title = 'Delete Task',
      subtitle = 'Are you sure you want to delete this task?';

  /// Configuration for deleting a category
  DeleteDialogConfig.category(String categoryTitle)
    : title = 'Delete Category',
      subtitle =
          'Are you sure you want to delete the category "$categoryTitle"? '
          'This action cannot be undone.';
}
