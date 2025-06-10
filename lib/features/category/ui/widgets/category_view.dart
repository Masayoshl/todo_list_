import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/config/theme/app_theme.dart';
import 'package:todo_app/core/enums/category_colors.dart';

import 'package:todo_app/features/category/ui/utils/task_actions.dart';

import 'package:todo_app/features/category/ui/enums/category_page_destinations.dart';
import 'package:todo_app/features/category/ui/bloc/category_bloc.dart';
import 'package:todo_app/features/category/ui/widgets/category_appbar.dart';
import 'package:todo_app/features/category/ui/widgets/category_body.dart';

import 'package:todo_app/shared/widgets/buttons/add_floating_action_button.dart';

class CategoryView extends StatefulWidget {
  const CategoryView({super.key});

  @override
  State<CategoryView> createState() => _CategoryViewState();
}

class _CategoryViewState extends State<CategoryView>
    with SingleTickerProviderStateMixin {
  ///
  /// Creates a list of tabs based on the [CategoryPageDestinations] enum.
  static List<Tab> _makeTabs() {
    return CategoryPageDestinations.values
        .map(
          (season) =>
              Tab(text: season.title, icon: Icon(season.icon), height: 64),
        )
        .toList();
  }

  late final TabController tabController;
  final List<Tab> tabs = _makeTabs();

  @override
  void initState() {
    tabController = TabController(
      length: CategoryPageDestinations.values.length,
      vsync: this,
    );
    super.initState();
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CategoryBloc, CategoryState>(
      listenWhen: (previous, current) => current is CategoryDeleted,
      listener: (context, state) {
        Navigator.of(context).pop();
      },
      child: BlocBuilder<CategoryBloc, CategoryState>(
        builder: (context, state) {
          if (state is CategoryLoading || state is CategoryInitial) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is CategoryLoaded) {
            //
            final theme = AppTheme.scopedTheme(
              baseTheme: Theme.of(context),
              seedColor: CategoryColor.fromString(state.category.color).color,
            );

            return Theme(
              data: theme,
              //
              child: Scaffold(
                //
                appBar: CategoryAppBar(
                  category: state.category,
                  tabController: tabController,
                  tabs: tabs,
                ),

                //
                body: CategoryBody(tabController: tabController),

                //
                floatingActionButton: Builder(
                  builder: (context) {
                    return AddFloatingActionButton(
                      title: 'Add Task',
                      tooltip: 'Add a new Task',
                      onPressed: () async =>
                          TaskActions.createTask(context, state.category),
                    );
                  },
                ),
                //
              ),
            );
          } else if (state is CategoryError) {
            return Center(child: Text(state.message));
          } else {
            return const SizedBox.shrink();
          }
        },
      ),
    );
  }
}
