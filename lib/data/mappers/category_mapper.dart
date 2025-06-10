import 'package:drift/drift.dart';
import 'package:todo_app/data/datasources/app_database.dart';
import 'package:todo_app/domain/models/category.dart';

extension CategoryMapper on CategoryDrift {
  Category toDomain() => Category(id: id, title: title, color: color);
}

extension CategoryDomainMapper on Category {
  CategoriesCompanion toDrift() =>
      CategoriesCompanion(title: Value(title), color: Value(color));
}
