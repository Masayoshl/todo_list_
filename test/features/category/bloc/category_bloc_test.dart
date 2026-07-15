import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:todo_app/domain/models/category.dart';
import 'package:todo_app/domain/models/task.dart';
import 'package:todo_app/features/category/ui/bloc/category_bloc.dart';

import '../../../helpers/mocks/repo/mock_category_repo.dart';
import '../../../helpers/mocks/repo/mock_task_repo.dart';

void main() {
  late MockCategoryRepo mockCategoryRepo;
  late MockTaskRepo mockTaskRepo;
  late CategoryBloc categoryBloc;

  // Test data
  final mockCategory = Category(id: 1, title: 'Test Category', color: 'blue');
  final mockTask = Task(
    id: 1,
    title: 'Test Task',
    isCompleted: false,
    categoryId: 1,
    description: 'Test Description',
    createdAt: DateTime.now(),
  );
  final mockTasks = [mockTask];

  setUpAll(() {
    registerFallbackValue(mockCategory);
    registerFallbackValue(mockTask);
  });

  setUp(() {
    mockCategoryRepo = MockCategoryRepo();
    mockTaskRepo = MockTaskRepo();
    categoryBloc = CategoryBloc(
      categoryRepo: mockCategoryRepo,
      taskRepo: mockTaskRepo,
    );
  });

  tearDown(() {
    categoryBloc.close();
  });

  group('CategoryBloc', () {
    test('initial state is CategoryInitial', () {
      expect(categoryBloc.state, equals(CategoryInitial()));
    });

    group('LoadCategory event', () {
      blocTest<CategoryBloc, CategoryState>(
        'emits [CategoryLoading, CategoryLoaded] on LoadCategory success',
        build: () {
          when(
            () => mockCategoryRepo.getCategoryById(1),
          ).thenAnswer((_) async => mockCategory);
          when(
            () => mockTaskRepo.getTasksByCategoryId(1),
          ).thenAnswer((_) async => mockTasks);
          return CategoryBloc(
            categoryRepo: mockCategoryRepo,
            taskRepo: mockTaskRepo,
          );
        },
        act: (bloc) => bloc.add(LoadCategory(1)),
        expect: () => [
          CategoryLoading(),
          CategoryLoaded(mockCategory, mockTasks),
        ],
      );

      blocTest<CategoryBloc, CategoryState>(
        'emits [CategoryLoading, CategoryError] on category repo failure',
        build: () {
          when(
            () => mockCategoryRepo.getCategoryById(1),
          ).thenThrow(Exception('Category not found'));
          return CategoryBloc(
            categoryRepo: mockCategoryRepo,
            taskRepo: mockTaskRepo,
          );
        },
        act: (bloc) => bloc.add(LoadCategory(1)),
        expect: () => [CategoryLoading(), isA<CategoryError>()],
      );

      blocTest<CategoryBloc, CategoryState>(
        'emits [CategoryLoading, CategoryError] on task repo failure',
        build: () {
          when(
            () => mockCategoryRepo.getCategoryById(1),
          ).thenAnswer((_) async => mockCategory);
          when(
            () => mockTaskRepo.getTasksByCategoryId(1),
          ).thenThrow(Exception('Tasks not found'));
          return CategoryBloc(
            categoryRepo: mockCategoryRepo,
            taskRepo: mockTaskRepo,
          );
        },
        act: (bloc) => bloc.add(LoadCategory(1)),
        expect: () => [CategoryLoading(), isA<CategoryError>()],
      );
    });

    group('UpdateCategory event', () {
      final updatedCategory = Category(
        id: 1,
        title: 'Updated Title',
        color: 'red',
      );

      blocTest<CategoryBloc, CategoryState>(
        'updates category and reloads data on success',
        build: () {
          when(
            () => mockCategoryRepo.updateCategory(any()),
          ).thenAnswer((_) async {});
          when(
            () => mockCategoryRepo.getCategoryById(1),
          ).thenAnswer((_) async => updatedCategory);
          when(
            () => mockTaskRepo.getTasksByCategoryId(1),
          ).thenAnswer((_) async => mockTasks);
          return CategoryBloc(
            categoryRepo: mockCategoryRepo,
            taskRepo: mockTaskRepo,
          );
        },
        act: (bloc) => bloc.add(UpdateCategory(updatedCategory)),
        expect: () => [
          CategoryLoading(),
          CategoryLoaded(updatedCategory, mockTasks),
        ],
      );

      blocTest<CategoryBloc, CategoryState>(
        'emits CategoryError on update failure',
        build: () {
          when(
            () => mockCategoryRepo.updateCategory(any()),
          ).thenThrow(Exception('Update failed'));
          return CategoryBloc(
            categoryRepo: mockCategoryRepo,
            taskRepo: mockTaskRepo,
          );
        },
        act: (bloc) => bloc.add(UpdateCategory(updatedCategory)),
        expect: () => [isA<CategoryError>()],
      );
    });

    group('DeleteCategory event', () {
      blocTest<CategoryBloc, CategoryState>(
        'emits CategoryDeleted on successful deletion',
        build: () {
          when(
            () => mockCategoryRepo.deleteCategory(1),
          ).thenAnswer((_) async {});
          return CategoryBloc(
            categoryRepo: mockCategoryRepo,
            taskRepo: mockTaskRepo,
          );
        },
        act: (bloc) => bloc.add(DeleteCategory(1)),
        expect: () => [CategoryDeleted()],
      );

      blocTest<CategoryBloc, CategoryState>(
        'emits CategoryError on deletion failure',
        build: () {
          when(
            () => mockCategoryRepo.deleteCategory(1),
          ).thenThrow(Exception('Delete failed'));
          return CategoryBloc(
            categoryRepo: mockCategoryRepo,
            taskRepo: mockTaskRepo,
          );
        },
        act: (bloc) => bloc.add(DeleteCategory(1)),
        expect: () => [isA<CategoryError>()],
      );
    });

    group('AddTask event', () {
      blocTest<CategoryBloc, CategoryState>(
        'adds task and reloads category on success',
        build: () {
          when(() => mockTaskRepo.addTask(any())).thenAnswer((_) async {});
          when(
            () => mockCategoryRepo.getCategoryById(1),
          ).thenAnswer((_) async => mockCategory);
          when(
            () => mockTaskRepo.getTasksByCategoryId(1),
          ).thenAnswer((_) async => mockTasks);
          return CategoryBloc(
            categoryRepo: mockCategoryRepo,
            taskRepo: mockTaskRepo,
          );
        },
        act: (bloc) => bloc.add(
          AddTask(
            categoryId: 1,
            taskTitle: 'New Task',
            taskDescription: 'New Description',
          ),
        ),
        expect: () => [
          CategoryLoading(),
          CategoryLoaded(mockCategory, mockTasks),
        ],
      );

      blocTest<CategoryBloc, CategoryState>(
        'emits CategoryError on add task failure',
        build: () {
          when(
            () => mockTaskRepo.addTask(any()),
          ).thenThrow(Exception('Add task failed'));
          return CategoryBloc(
            categoryRepo: mockCategoryRepo,
            taskRepo: mockTaskRepo,
          );
        },
        act: (bloc) => bloc.add(
          AddTask(
            categoryId: 1,
            taskTitle: 'New Task',
            taskDescription: 'New Description',
          ),
        ),
        expect: () => [isA<CategoryError>()],
      );
    });

    group('ToggleTaskCompletion event', () {
      blocTest<CategoryBloc, CategoryState>(
        'toggles task completion and reloads category on success',
        build: () {
          when(
            () => mockTaskRepo.toggleTaskCompletion(1, true),
          ).thenAnswer((_) async {});
          when(
            () => mockCategoryRepo.getCategoryById(1),
          ).thenAnswer((_) async => mockCategory);
          when(
            () => mockTaskRepo.getTasksByCategoryId(1),
          ).thenAnswer((_) async => mockTasks);
          return CategoryBloc(
            categoryRepo: mockCategoryRepo,
            taskRepo: mockTaskRepo,
          );
        },
        act: (bloc) => bloc.add(ToggleTaskCompletion(task: mockTask)),
        expect: () => [
          CategoryLoading(),
          CategoryLoaded(mockCategory, mockTasks),
        ],
      );

      blocTest<CategoryBloc, CategoryState>(
        'emits CategoryError on toggle failure',
        build: () {
          when(
            () => mockTaskRepo.toggleTaskCompletion(1, true),
          ).thenThrow(Exception('Toggle failed'));
          return CategoryBloc(
            categoryRepo: mockCategoryRepo,
            taskRepo: mockTaskRepo,
          );
        },
        act: (bloc) => bloc.add(ToggleTaskCompletion(task: mockTask)),
        expect: () => [
          isA<CategoryError>().having(
            (e) => e.message,
            'message',
            contains('Failed to toggle task completion'),
          ),
        ],
      );
    });

    group('UpdateTask event', () {
      final updatedTask = Task(
        id: 1,
        title: 'Updated Task',
        isCompleted: true,
        categoryId: 1,
        description: 'Updated Description',
        createdAt: DateTime.now(),
      );

      blocTest<CategoryBloc, CategoryState>(
        'updates task and reloads category on success',
        build: () {
          when(() => mockTaskRepo.updateTask(any())).thenAnswer((_) async {});
          when(
            () => mockCategoryRepo.getCategoryById(1),
          ).thenAnswer((_) async => mockCategory);
          when(
            () => mockTaskRepo.getTasksByCategoryId(1),
          ).thenAnswer((_) async => mockTasks);
          return CategoryBloc(
            categoryRepo: mockCategoryRepo,
            taskRepo: mockTaskRepo,
          );
        },
        act: (bloc) => bloc.add(UpdateTask(updatedTask)),
        expect: () => [
          CategoryLoading(),
          CategoryLoaded(mockCategory, mockTasks),
        ],
      );

      blocTest<CategoryBloc, CategoryState>(
        'emits CategoryError on update failure',
        build: () {
          when(
            () => mockTaskRepo.updateTask(any()),
          ).thenThrow(Exception('Update failed'));
          return CategoryBloc(
            categoryRepo: mockCategoryRepo,
            taskRepo: mockTaskRepo,
          );
        },
        act: (bloc) => bloc.add(UpdateTask(updatedTask)),
        expect: () => [isA<CategoryError>()],
      );
    });

    group('DeleteTask event', () {
      blocTest<CategoryBloc, CategoryState>(
        'deletes task and reloads category on success',
        build: () {
          when(() => mockTaskRepo.deleteTask(1)).thenAnswer((_) async {});
          when(
            () => mockCategoryRepo.getCategoryById(1),
          ).thenAnswer((_) async => mockCategory);
          when(
            () => mockTaskRepo.getTasksByCategoryId(1),
          ).thenAnswer((_) async => []);
          return CategoryBloc(
            categoryRepo: mockCategoryRepo,
            taskRepo: mockTaskRepo,
          );
        },
        act: (bloc) => bloc.add(DeleteTask(mockTask)),
        expect: () => [CategoryLoading(), CategoryLoaded(mockCategory, [])],
      );

      blocTest<CategoryBloc, CategoryState>(
        'emits CategoryError on delete failure',
        build: () {
          when(
            () => mockTaskRepo.deleteTask(1),
          ).thenThrow(Exception('Delete failed'));
          return CategoryBloc(
            categoryRepo: mockCategoryRepo,
            taskRepo: mockTaskRepo,
          );
        },
        act: (bloc) => bloc.add(DeleteTask(mockTask)),
        expect: () => [isA<CategoryError>()],
      );
    });

    group('createTask method', () {
      test('creates task with correct properties', () {
        final task = categoryBloc.createTask(
          title: 'Test Task',
          description: 'Test Description',
          categoryId: 1,
        );

        expect(task.title, 'Test Task');
        expect(task.description, 'Test Description');
        expect(task.categoryId, 1);
        expect(task.isCompleted, false);
        expect(task.createdAt, isA<DateTime>());
        expect(task.id, isNull);
      });

      test('creates task with current timestamp', () {
        final before = DateTime.now();
        final task = categoryBloc.createTask(
          title: 'Test',
          description: 'Test',
          categoryId: 1,
        );
        final after = DateTime.now();

        expect(
          task.createdAt.isAfter(before.subtract(Duration(seconds: 1))),
          true,
        );
        expect(task.createdAt.isBefore(after.add(Duration(seconds: 1))), true);
      });
    });
  });
}
