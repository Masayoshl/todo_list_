import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:todo_app/data/repo/category_drift_repo.dart';
import 'package:todo_app/data/repo/task_drift_repo.dart';
import 'package:todo_app/di/injector.dart';

import 'package:todo_app/features/category/ui/bloc/category_bloc.dart';
import 'package:todo_app/features/category/ui/widgets/category_view.dart';

class CategoryPage extends StatelessWidget {
  final int categoryId;
  const CategoryPage({super.key, required this.categoryId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CategoryBloc(
        categoryRepo: getIt.get<CategoryDriftRepo>(),
        taskRepo: getIt.get<TaskDriftRepo>(),
      )..add(LoadCategory(categoryId)),
      child: CategoryView(),
    );
  }
}
