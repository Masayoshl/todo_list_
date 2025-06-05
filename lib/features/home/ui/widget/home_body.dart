import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/core/enums/category_colors.dart';
import 'package:todo_app/features/home/ui/bloc/home_bloc.dart';
import 'package:todo_app/features/home/ui/widget/category_list_tile.dart';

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
          } else if (state is HomeEmpty) {
            return const Center(
              child: Text('For now, there are no categories'),
            );
          } else if (state is HomeLoaded) {
            final categories = state.categories;

            return ListView.builder(
              padding: const EdgeInsets.all(4),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                return CategoryListTile(
                  label: category.title,
                  categoryColor: CategoryColor.fromString(category.color).color,

                  onTap: () async {
                    await Navigator.pushNamed(
                      context,
                      '/category',
                      arguments: category.id!,
                    );
                    if (context.mounted) {
                      context.read<HomeBloc>().add(LoadCategories());
                    }
                  },
                );
              },
            );
          } else {
            return const Center(child: Text('No categories found'));
          }
        },
      ),
    );
  }
}
