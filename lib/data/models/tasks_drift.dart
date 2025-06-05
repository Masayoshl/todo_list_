import 'package:drift/drift.dart';
import 'package:todo_app/data/models/categories_drift.dart';

@DataClassName('TaskDrift')
class Tasks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text().withLength(min: 1, max: 64)();
  TextColumn get description =>
      text().withDefault(const Constant('')).withLength(max: 512)();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  IntColumn get categoryId => integer().references(Categories, #id)();
}
