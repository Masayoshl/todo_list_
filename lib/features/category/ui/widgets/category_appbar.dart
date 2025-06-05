import 'package:flutter/material.dart';

import 'package:todo_app/domain/models/category.dart';

import 'package:todo_app/features/category/ui/controller/category_actions.dart';

import 'package:todo_app/shared/widgets/bottom_sheets/settings_bottom_sheet.dart';

class CategoryAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CategoryAppBar({
    super.key,
    required this.category,
    required this.tabController,
    required this.tabs,
  });
  final Category category;
  final TabController tabController;
  final List<Tab> tabs;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AppBar(
      backgroundColor: theme.colorScheme.primary,
      title: Tooltip(
        message: category.title,
        textStyle: theme.textTheme.titleLarge?.copyWith(
          color: theme.colorScheme.onPrimary,
        ),
        child: Text(
          category.title,
          maxLines: 1,
          style: theme.textTheme.displaySmall?.copyWith(
            color: theme.colorScheme.onPrimary,
          ),
        ),
      ),
      actions: [
        Builder(
          builder: (context) {
            return IconButton(
              onPressed: () async {
                await SettingsBottomSheet.show(
                  context: context,
                  title: 'Category Settings',
                  editLabel: 'Edit Category',
                  deleteLabel: 'Delete Category',
                  onEdit: () async =>
                      CategoryActions.onEditCategory(context, category),
                  onDelete: () async =>
                      CategoryActions.onDeleteCategory(context, category),
                );
              },
              icon: Icon(Icons.more_vert_rounded),
            );
          },
        ),
      ],

      bottom: TabBar(
        controller: tabController,
        tabs: tabs,
        dividerColor: Colors.transparent,
        indicatorSize: TabBarIndicatorSize.tab,
        indicatorPadding: const EdgeInsets.symmetric(
          vertical: 4,
          horizontal: 4,
        ),
        indicatorColor: theme.colorScheme.surface,
        labelColor: theme.colorScheme.surface,
        unselectedLabelColor: theme.colorScheme.surface,
      ),
    );
  }

  @override
  Size get preferredSize =>
      Size.fromHeight(kToolbarHeight + tabs.first.height!);
}
