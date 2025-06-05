import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/data/repo/category_drift_repo.dart';
import 'package:todo_app/di/injector.dart';
import 'package:todo_app/features/home/ui/bloc/home_bloc.dart';

import 'package:todo_app/features/home/ui/widget/home_view.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          HomeBloc(getIt.get<CategoryDriftRepo>())..add(LoadCategories()),
      child: HomeView(),
    );
  }
}
