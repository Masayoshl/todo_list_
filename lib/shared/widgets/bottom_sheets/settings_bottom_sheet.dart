import 'package:flutter/material.dart';
import 'package:todo_app/shared/widgets/text/form_title.dart';

class SettingsBottomSheet extends StatelessWidget {
  final String title;
  final String editLabel;
  final String deleteLabel;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const SettingsBottomSheet({
    super.key,
    required this.title,
    required this.editLabel,
    required this.deleteLabel,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      padding: EdgeInsets.only(left: 16, right: 16, bottom: 24 + bottomInset),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 8),
          FormTitle(text: title),
          ListTile(
            leading: const Icon(Icons.edit_outlined),
            title: Text(editLabel),
            onTap: () async {
              Navigator.of(context).pop(); // Close the settings bottom sheet
              await Future.delayed(const Duration(milliseconds: 200));
              onEdit(); // Call the onEdit callback
            },
          ),
          ListTile(
            leading: Icon(
              Icons.delete_outline_rounded,
              color: theme.colorScheme.error,
            ),
            title: Text(
              deleteLabel,
              style: TextStyle(color: theme.colorScheme.error),
            ),
            onTap: () async {
              Navigator.of(context).pop(); // Close the settings bottom sheet
              await Future.delayed(const Duration(milliseconds: 200));
              onDelete(); // Call the onDelete callback
            },
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  static Future<void> show({
    required BuildContext context,
    required String title,
    required String editLabel,
    required String deleteLabel,
    required VoidCallback onEdit,
    required VoidCallback onDelete,
  }) async {
    await showModalBottomSheet<void>(
      showDragHandle: true,
      enableDrag: true,
      isDismissible: true,
      isScrollControlled: true,
      useRootNavigator: true,
      context: context,
      builder: (context) => SettingsBottomSheet(
        title: title,
        editLabel: editLabel,
        deleteLabel: deleteLabel,
        onEdit: onEdit,
        onDelete: onDelete,
      ),
      sheetAnimationStyle: AnimationStyle(
        curve: Curves.bounceInOut,
        duration: Durations.medium4,
      ),
    );
  }
}
