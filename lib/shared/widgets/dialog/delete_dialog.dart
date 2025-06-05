import 'package:flutter/material.dart';

Future<bool?> showDeleteDialog({
  required BuildContext context,
  required String title,
  required String subtitle,
  String cancelLabel = 'Cancel',
  String confirmLabel = 'Delete',
  Color? confirmColor,
}) {
  final theme = Theme.of(context);
  return showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(subtitle),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(cancelLabel),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(
            confirmLabel,
            style: TextStyle(color: confirmColor ?? theme.colorScheme.error),
          ),
        ),
      ],
    ),
  );
}
