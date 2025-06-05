import 'dart:developer';

import 'package:drift/drift.dart';
import 'package:todo_app/core/enums/category_colors.dart';
import 'package:todo_app/data/datasources/app_database.dart';
import 'package:todo_app/di/injector.dart';
import 'package:todo_app/domain/models/category.dart';
import 'package:todo_app/domain/repo/category_repo.dart';

class CategoryDriftRepo extends CategoryRepo {
  final AppDatabase _appDatabase = getIt.get<AppDatabase>();

  @override
  Future<void> addCategory(Category category) async {
    try {
      await _appDatabase
          .into(_appDatabase.categories)
          .insert(
            CategoriesCompanion(
              title: Value(category.title),
              color: Value(category.color.name),
            ),
          );
    } catch (e) {
      log('Error add category: $e');
      rethrow;
    }
  }

  @override
  Future<void> deleteCategory(int id) async {
    try {
      final tasksToDelete = _appDatabase.delete(_appDatabase.tasks)
        ..where((tbl) => tbl.categoryId.equals(id));
      await tasksToDelete.go();

      final categoryToDelete = _appDatabase.delete(_appDatabase.categories)
        ..where((tbl) => tbl.id.equals(id));
      await categoryToDelete.go();
    } catch (e) {
      log('Error deleting category and its tasks: $e');
      rethrow;
    }
  }

  @override
  Future<List<Category>> getAllCategories() async {
    try {
      final categories = await _appDatabase
          .select(_appDatabase.categories)
          .get();

      return categories
          .map(
            (driftCategory) => Category(
              id: driftCategory.id,
              title: driftCategory.title,
              color: CategoryColor.fromString(driftCategory.color),
            ),
          )
          .toList();
    } catch (e) {
      log('Error fetching categories: $e');
      rethrow;
    }
  }

  @override
  Future<Category> getCategoryById(int id) async {
    try {
      final query = _appDatabase.select(_appDatabase.categories)
        ..where((tbl) => tbl.id.equals(id));

      final category = await query.getSingle();

      return Category(
        id: category.id,
        title: category.title,
        color: CategoryColor.fromString(category.color),
      );
    } catch (e) {
      log('Error getting category by ID: $e');
      rethrow;
    }
  }

  @override
  Future<void> updateCategory(Category category) async {
    if (category.id == null) {
      throw ArgumentError('Category ID cannot be null for update');
    }
    try {
      await (_appDatabase.update(
        _appDatabase.categories,
      )..where((tbl) => tbl.id.equals(category.id!))).write(
        CategoriesCompanion(
          id: Value(category.id!),
          title: Value(category.title),
          color: Value(category.color.name),
        ),
      );
    } catch (e) {
      log('Error updating category: $e');
      rethrow;
    }
  }
}
