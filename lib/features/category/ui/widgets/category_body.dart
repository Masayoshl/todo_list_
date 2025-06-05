import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:todo_app/features/category/ui/bloc/category_bloc.dart';
import 'package:todo_app/features/category/ui/controller/task_actions.dart';

import 'package:todo_app/features/category/ui/widgets/task_list_tile_view.dart';

class CategoryBody extends StatelessWidget {
  const CategoryBody({super.key, required this.tabController});

  final TabController tabController;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4),
      child: BlocBuilder<CategoryBloc, CategoryState>(
        builder: (context, state) {
          if (state is CategoryLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is CategoryError) {
            return Center(child: Text(state.message));
          } else if (state is CategoryLoaded) {
            return TabBarView(
              controller: tabController,
              children: [
                Builder(
                  builder: (context) {
                    return TaskListTileView(
                      tasks: state.tasks,
                      onTaskToggle: (task) {
                        context.read<CategoryBloc>().add(
                          ToggleTaskCompletion(task: task),
                        );
                      },
                      onTaskLongPress: (task) =>
                          TaskActions.onTaskLongPress(context, task),
                    );
                  },
                ),

                TaskListTileView(
                  tasks: state.completedTasks,
                  onTaskToggle: (task) {
                    context.read<CategoryBloc>().add(
                      ToggleTaskCompletion(task: task),
                    );
                  },
                  onTaskLongPress: (task) =>
                      TaskActions.onTaskLongPress(context, task),
                ),
                TaskListTileView(
                  tasks: state.pendingTasks,
                  onTaskToggle: (task) {
                    context.read<CategoryBloc>().add(
                      ToggleTaskCompletion(task: task),
                    );
                  },
                  onTaskLongPress: (task) =>
                      TaskActions.onTaskLongPress(context, task),
                ),
              ],
            );
          }
          return const Center(child: Text('Unknown state'));
        },
      ),
    );
  }
}
