import 'package:todo_app/domain/models/category.dart';

abstract class CategoryRepo {
  Future<List<Category>> getAllCategories();
  Future<Category> getCategoryById(int id);
  Future<void> addCategory(Category category);
  Future<void> updateCategory(Category category);
  Future<void> deleteCategory(int id);
}
