import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/data/datasources/app_database.dart';
import 'package:todo_app/data/repo/category_drift_repo.dart';
import 'package:todo_app/domain/models/category.dart';

void main() {
  late AppDatabase db;
  late CategoryDriftRepo repo;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = CategoryDriftRepo(db);
  });

  tearDown(() async {
    await db.close();
  });

  group('CategoryDriftRepo', () {
    test('addCategory() adds category', () async {
      final category = Category(title: 'Work', color: 'blue');

      await repo.addCategory(category);

      final all = await repo.getAllCategories();
      expect(all, hasLength(1));
      expect(all.first.title, 'Work');
      expect(all.first.color, 'blue');
    });

    test('getCategoryById() returns correct category', () async {
      final category = Category(title: 'Study', color: 'red');
      await repo.addCategory(category);

      final all = await repo.getAllCategories();
      final added = all.first;

      final byId = await repo.getCategoryById(added.id!);
      expect(byId.id, added.id);
      expect(byId.title, 'Study');
      expect(byId.color, 'red');
    });

    test('updateCategory() updates data', () async {
      final category = Category(title: 'Home', color: 'green');
      await repo.addCategory(category);

      final original = (await repo.getAllCategories()).first;

      final updated = original.copyWith(title: 'Updated Home', color: 'purple');
      await repo.updateCategory(updated);

      final result = await repo.getCategoryById(updated.id!);
      expect(result.id, updated.id);
      expect(result.title, 'Updated Home');
      expect(result.color, 'purple');
    });

    test('deleteCategory() deletes category and its tasks', () async {
      final category = Category(title: 'Temp', color: 'grey');
      await repo.addCategory(category);

      final added = (await repo.getAllCategories()).first;

      await db
          .into(db.tasks)
          .insert(
            TasksCompanion.insert(title: 'Some task', categoryId: added.id!),
          );

      await repo.deleteCategory(added.id!);

      final categories = await repo.getAllCategories();
      final tasks = await db.select(db.tasks).get();

      expect(categories, isEmpty);
      expect(tasks, isEmpty);
    });

    test('updateCategory() throws error if id == null', () async {
      final category = Category(title: 'No ID', color: 'red');
      expect(
        () => repo.updateCategory(category),
        throwsA(isA<ArgumentError>()),
      );
    });
  });
}
