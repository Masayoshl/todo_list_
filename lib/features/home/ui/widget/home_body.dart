import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:todo_app/features/home/ui/bloc/home_bloc.dart';

import 'package:todo_app/features/home/ui/widget/category_list_tile_view.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          if (state is HomeLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is HomeError) {
            return Center(child: Text(state.message));
          } else if (state is HomeLoaded) {
            if (state.categories.isEmpty) {
              return const Center(
                child: Text('For now, there are no categories'),
              );
            }
            return CategoryListTileView(categories: state.categories);
          } else {
            return const Center(child: Text('No categories found'));
          }
        },
      ),
    );
  }
}
