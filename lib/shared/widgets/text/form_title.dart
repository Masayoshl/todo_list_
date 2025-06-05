import 'package:flutter/material.dart';

class FormTitle extends StatelessWidget {
  const FormTitle({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text(
      text,
      style: theme.textTheme.headlineSmall?.copyWith(
        color: theme.colorScheme.onSurface,
      ),
    );
  }
}
