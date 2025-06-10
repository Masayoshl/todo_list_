import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/domain/models/task.dart';

import 'package:todo_app/features/category/ui/bloc/category_bloc.dart';
import 'package:todo_app/features/category/ui/utils/task_actions.dart';

import 'package:todo_app/features/category/ui/widgets/task_list_tile_view.dart';

class CategoryBody extends StatelessWidget {
  const CategoryBody({super.key, required this.tabController});

  final TabController tabController;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4),
      child: BlocBuilder<CategoryBloc, CategoryState>(
        buildWhen: (previous, current) => current is CategoryLoaded,
        builder: (context, state) {
          final loadedState = state as CategoryLoaded;

          return TabBarView(
            controller: tabController,
            children: [
              _buildTaskTab(context, loadedState.tasks),
              _buildTaskTab(context, loadedState.completedTasks),
              _buildTaskTab(context, loadedState.pendingTasks),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTaskTab(BuildContext context, List<Task> tasks) {
    return TaskListTileView(
      tasks: tasks,
      onTaskToggle: (task) {
        context.read<CategoryBloc>().add(ToggleTaskCompletion(task: task));
      },
      onTaskLongPress: (task) => TaskActions.onTaskLongPress(context, task),
    );
  }
}
