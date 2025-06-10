import 'package:flutter/material.dart';

import 'package:todo_app/features/home/ui/utils/home_actions.dart';
import 'package:todo_app/features/home/ui/widget/home_body.dart';

import 'package:todo_app/shared/widgets/buttons/add_floating_action_button.dart';
import 'package:todo_app/shared/widgets/buttons/theme_mode_button.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        leading: ThemeModeButton(),
        title: Text(
          'Categories',
          style: theme.textTheme.displaySmall?.copyWith(
            color: theme.colorScheme.onPrimary,
          ),
        ),
      ),
      body: HomeBody(),
      floatingActionButton: AddFloatingActionButton(
        title: 'Add Category',
        tooltip: 'Add a new Category',
        onPressed: () => HomeActions.createCategory(context),
      ),
    );
  }
}
