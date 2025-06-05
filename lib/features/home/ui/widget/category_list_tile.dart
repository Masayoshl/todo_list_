import 'package:flutter/material.dart';

class CategoryListTile extends StatelessWidget {
  final String label;
  final Color categoryColor;
  final VoidCallback onTap;
  final double height = 68.0;
  const CategoryListTile({
    super.key,
    required this.label,
    required this.onTap,
    required this.categoryColor,
  });

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(10);
    final theme = Theme.of(context);
    final colorScheme = ColorScheme.fromSeed(
      seedColor: categoryColor,
      brightness: theme.brightness,
      dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
    );

    return Container(
      height: height,
      padding: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      child: Material(
        elevation: 2.5,
        borderRadius: borderRadius,
        child: InkWell(
          borderRadius: borderRadius,
          onTap: onTap,
          child: Ink(
            padding: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
            decoration: BoxDecoration(
              borderRadius: borderRadius,
              color: colorScheme.primaryContainer,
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
