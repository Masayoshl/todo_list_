import 'package:drift/drift.dart';

@DataClassName('CategoryDrift')
class Categories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text().withLength(min: 1, max: 64)();
  TextColumn get color => text()();
}
