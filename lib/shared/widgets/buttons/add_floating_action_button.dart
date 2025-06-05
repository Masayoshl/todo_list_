import 'package:flutter/material.dart';

class AddFloatingActionButton extends StatelessWidget {
  final String title;
  final String tooltip;
  final VoidCallback onPressed;

  const AddFloatingActionButton({
    super.key,
    required this.title,
    required this.tooltip,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return FloatingActionButton.extended(
      backgroundColor: theme.colorScheme.primary,
      foregroundColor: theme.colorScheme.onPrimary,
      tooltip: tooltip,
      onPressed: onPressed,
      icon: const Icon(Icons.add),
      label: Text(
        title,
        style: theme.textTheme.bodyLarge?.copyWith(
          color: theme.colorScheme.onPrimary,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
