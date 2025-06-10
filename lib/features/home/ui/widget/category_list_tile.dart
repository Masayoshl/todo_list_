import 'package:flutter/material.dart';
import 'package:todo_app/config/theme/app_theme.dart';

class CategoryListTile extends StatelessWidget {
  final String label;
  final Color categoryColor;
  final VoidCallback onTap;
  final VoidCallback onLongPress;
  final double height = 68.0;
  const CategoryListTile({
    super.key,
    required this.label,
    required this.onTap,
    required this.categoryColor,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(10);
    final theme = Theme.of(context);
    final colorScheme = AppTheme.createColorScheme(
      brightness: theme.brightness,
      seedColor: categoryColor,
    );

    return Container(
      height: 68.0,
      padding: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      child: Material(
        elevation: 2.5,
        borderRadius: borderRadius,
        child: InkWell(
          borderRadius: borderRadius,
          onTap: onTap,
          onLongPress: onLongPress,
          child: Ink(
            padding: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
            decoration: BoxDecoration(
              borderRadius: borderRadius,
              color: colorScheme.primary,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 8,
                children: [
                  Icon(
                    Icons.format_list_bulleted_rounded,
                    color: colorScheme.onPrimaryFixed,
                  ),
                  Expanded(
                    flex: 1,
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: colorScheme.onPrimaryFixed,
                      ),
                    ),
                  ),

                  Icon(
                    Icons.chevron_right_rounded,
                    color: colorScheme.onPrimaryFixed,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
