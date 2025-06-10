import 'dart:developer';

import 'package:todo_app/data/datasources/app_database.dart';
import 'package:todo_app/data/mappers/category_mapper.dart';
import 'package:todo_app/domain/models/category.dart';
import 'package:todo_app/domain/repo/category_repo.dart';

class CategoryDriftRepo extends CategoryRepo {
  final AppDatabase _appDatabase;

  CategoryDriftRepo(this._appDatabase);

  @override
  Future<void> addCategory(Category category) async {
    try {
      await _appDatabase
          .into(_appDatabase.categories)
          .insert(category.toDrift());
    } catch (e) {
      log('Error add category: $e');
      rethrow;
    }
  }

  @override
  Future<void> deleteCategory(int id) async {
    try {
      await _appDatabase.transaction(() async {
        final tasksToDelete = _appDatabase.delete(_appDatabase.tasks)
          ..where((tbl) => tbl.categoryId.equals(id));
        await tasksToDelete.go();

        final categoryToDelete = _appDatabase.delete(_appDatabase.categories)
          ..where((tbl) => tbl.id.equals(id));
        await categoryToDelete.go();
      });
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
          .map((driftCategory) => driftCategory.toDomain())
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

      return category.toDomain();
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
      )..where((tbl) => tbl.id.equals(category.id!))).write(category.toDrift());
    } catch (e) {
      log('Error updating category: $e');
      rethrow;
    }
  }
}
