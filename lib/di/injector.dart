import 'package:get_it/get_it.dart';
import 'package:todo_app/data/datasources/app_database.dart';
import 'package:todo_app/data/repo/category_drift_repo.dart';
import 'package:todo_app/data/repo/task_drift_repo.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton<AppDatabase>(() => AppDatabase());

  getIt.registerLazySingleton<CategoryDriftRepo>(
    () => CategoryDriftRepo(getIt.get<AppDatabase>()),
  );

  getIt.registerLazySingleton<TaskDriftRepo>(
    () => TaskDriftRepo(getIt.get<AppDatabase>()),
  );
}
