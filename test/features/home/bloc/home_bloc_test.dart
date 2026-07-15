import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:todo_app/core/enums/category_colors.dart';
import 'package:todo_app/domain/models/category.dart';

import 'package:todo_app/features/home/ui/bloc/home_bloc.dart';

import '../../../helpers/mocks/repo/mock_category_repo.dart';

void main() {
  late MockCategoryRepo mockCategoryRepo;
  late HomeBloc homeBloc;

  // Test data
  final mockCategories = [
    Category(id: 1, title: 'Work', color: CategoryColor.green.name),
    Category(id: 2, title: 'Personal', color: CategoryColor.red.name),
    Category(id: 3, title: 'Shopping', color: CategoryColor.blue.name),
  ];

  setUpAll(() {
    registerFallbackValue(Category(id: 1, title: 'Test', color: 'red'));
  });

  setUp(() {
    mockCategoryRepo = MockCategoryRepo();
    homeBloc = HomeBloc(mockCategoryRepo);
  });

  tearDown(() {
    homeBloc.close();
  });

  group('HomeBloc', () {
    test('initial state is HomeInitial', () {
      expect(homeBloc.state, equals(HomeInitial()));
    });

    group('LoadCategories event', () {
      blocTest<HomeBloc, HomeState>(
        'emits [HomeLoading, HomeLoaded] on LoadCategories success',
        build: () {
          when(
            () => mockCategoryRepo.getAllCategories(),
          ).thenAnswer((_) async => mockCategories);
          return HomeBloc(mockCategoryRepo);
        },
        act: (bloc) => bloc.add(LoadCategories()),
        expect: () => [HomeLoading(), HomeLoaded(mockCategories)],
      );

      blocTest<HomeBloc, HomeState>(
        'emits [HomeLoading, HomeError] on LoadCategories failure',
        build: () {
          when(
            () => mockCategoryRepo.getAllCategories(),
          ).thenThrow(Exception('Database connection failed'));
          return HomeBloc(mockCategoryRepo);
        },
        act: (bloc) => bloc.add(LoadCategories()),
        expect: () => [HomeLoading(), isA<HomeError>()],
      );

      blocTest<HomeBloc, HomeState>(
        'emits [HomeLoading, HomeLoaded] with empty list when no categories exist',
        build: () {
          when(
            () => mockCategoryRepo.getAllCategories(),
          ).thenAnswer((_) async => <Category>[]);
          return HomeBloc(mockCategoryRepo);
        },
        act: (bloc) => bloc.add(LoadCategories()),
        expect: () => [HomeLoading(), HomeLoaded(<Category>[])],
      );
    });

    group('AddCategory event', () {
      blocTest<HomeBloc, HomeState>(
        'emits [HomeLoading, HomeLoaded] after successful AddCategory',
        build: () {
          when(
            () => mockCategoryRepo.addCategory(any()),
          ).thenAnswer((_) async {});
          when(
            () => mockCategoryRepo.getAllCategories(),
          ).thenAnswer((_) async => mockCategories);
          return HomeBloc(mockCategoryRepo);
        },
        act: (bloc) =>
            bloc.add(const AddCategory('New Category', CategoryColor.blue)),
        expect: () => [HomeLoading(), HomeLoaded(mockCategories)],
      );

      blocTest<HomeBloc, HomeState>(
        'emits HomeError on AddCategory failure',
        build: () {
          when(
            () => mockCategoryRepo.addCategory(any()),
          ).thenThrow(Exception('Failed to save category'));
          return HomeBloc(mockCategoryRepo);
        },
        act: (bloc) =>
            bloc.add(const AddCategory('New Category', CategoryColor.blue)),
        expect: () => [isA<HomeError>()],
      );
    });

    group('DeleteCategory event', () {
      blocTest<HomeBloc, HomeState>(
        'emits [HomeLoading, HomeLoaded] after successful DeleteCategory',
        build: () {
          when(
            () => mockCategoryRepo.deleteCategory(1),
          ).thenAnswer((_) async {});
          when(
            () => mockCategoryRepo.getAllCategories(),
          ).thenAnswer((_) async => mockCategories.skip(1).toList());
          return HomeBloc(mockCategoryRepo);
        },
        act: (bloc) => bloc.add(const DeleteCategory(1)),
        expect: () => [
          HomeLoading(),
          HomeLoaded(mockCategories.skip(1).toList()),
        ],
      );

      blocTest<HomeBloc, HomeState>(
        'emits HomeError on DeleteCategory failure',
        build: () {
          when(
            () => mockCategoryRepo.deleteCategory(1),
          ).thenThrow(Exception('Category has associated tasks'));
          return HomeBloc(mockCategoryRepo);
        },
        act: (bloc) => bloc.add(const DeleteCategory(1)),
        expect: () => [isA<HomeError>()],
      );

      blocTest<HomeBloc, HomeState>(
        'handles deletion of non-existent category',
        build: () {
          when(
            () => mockCategoryRepo.deleteCategory(999),
          ).thenThrow(Exception('Category not found'));
          return HomeBloc(mockCategoryRepo);
        },
        act: (bloc) => bloc.add(const DeleteCategory(999)),
        expect: () => [isA<HomeError>()],
      );
    });

    group('UpdateCategory event', () {
      final updatedCategory = Category(
        id: 1,
        title: 'Updated Work',
        color: CategoryColor.orange.name,
      );

      blocTest<HomeBloc, HomeState>(
        'emits [HomeLoading, HomeLoaded] after successful UpdateCategory',
        build: () {
          when(
            () => mockCategoryRepo.updateCategory(any()),
          ).thenAnswer((_) async {});
          when(() => mockCategoryRepo.getAllCategories()).thenAnswer(
            (_) async => [updatedCategory, ...mockCategories.skip(1)],
          );
          return HomeBloc(mockCategoryRepo);
        },
        act: (bloc) => bloc.add(UpdateCategory(updatedCategory)),
        expect: () => [
          HomeLoading(),
          HomeLoaded([updatedCategory, ...mockCategories.skip(1)]),
        ],
        verify: (_) {
          verify(
            () => mockCategoryRepo.updateCategory(updatedCategory),
          ).called(1);
          verify(() => mockCategoryRepo.getAllCategories()).called(1);
        },
      );

      blocTest<HomeBloc, HomeState>(
        'emits HomeError on UpdateCategory failure',
        build: () {
          when(
            () => mockCategoryRepo.updateCategory(any()),
          ).thenThrow(Exception('Validation failed'));
          return HomeBloc(mockCategoryRepo);
        },
        act: (bloc) => bloc.add(UpdateCategory(updatedCategory)),
        expect: () => [
          isA<HomeError>().having(
            (e) => e.message,
            'message',
            contains('Failed to update category'),
          ),
        ],
      );

      blocTest<HomeBloc, HomeState>(
        'handles update of non-existent category',
        build: () {
          final nonExistentCategory = Category(
            id: 999,
            title: 'Non-existent',
            color: CategoryColor.blue.name,
          );
          when(
            () => mockCategoryRepo.updateCategory(nonExistentCategory),
          ).thenThrow(Exception('Category not found'));
          return HomeBloc(mockCategoryRepo);
        },
        act: (bloc) => bloc.add(
          UpdateCategory(
            Category(
              id: 999,
              title: 'Non-existent',
              color: CategoryColor.blue.name,
            ),
          ),
        ),
        expect: () => [isA<HomeError>()],
      );
    });

    group('Edge cases and error scenarios', () {
      blocTest<HomeBloc, HomeState>(
        'handles multiple rapid events correctly',
        build: () {
          when(
            () => mockCategoryRepo.getAllCategories(),
          ).thenAnswer((_) async => mockCategories);
          when(
            () => mockCategoryRepo.addCategory(any()),
          ).thenAnswer((_) async {});
          return HomeBloc(mockCategoryRepo);
        },
        act: (bloc) {
          bloc.add(LoadCategories());
          bloc.add(const AddCategory('Category 1', CategoryColor.blue));
          bloc.add(const AddCategory('Category 2', CategoryColor.green));
        },
        expect: () => [
          HomeLoading(),
          HomeLoaded(mockCategories),
          HomeLoading(),
          HomeLoaded(mockCategories),
          HomeLoading(),
          HomeLoaded(mockCategories),
        ],
      );

      blocTest<HomeBloc, HomeState>(
        'maintains state consistency during repository failures',
        build: () {
          when(
            () => mockCategoryRepo.getAllCategories(),
          ).thenAnswer((_) async => mockCategories);
          when(
            () => mockCategoryRepo.addCategory(any()),
          ).thenThrow(Exception('Network error'));
          return HomeBloc(mockCategoryRepo);
        },
        seed: () => HomeLoaded(mockCategories),
        act: (bloc) =>
            bloc.add(const AddCategory('Failed Category', CategoryColor.red)),
        expect: () => [isA<HomeError>()],
      );
    });

    group('State transitions', () {
      test('HomeLoaded state contains correct categories', () {
        final state = HomeLoaded(mockCategories);
        expect(state.categories, equals(mockCategories));
        expect(state.categories.length, 3);
      });

      test('HomeError state contains error message', () {
        const errorMessage = 'Something went wrong';
        const state = HomeError(errorMessage);
        expect(state.message, errorMessage);
      });

      test('states implement equality correctly', () {
        expect(HomeInitial(), equals(HomeInitial()));
        expect(HomeLoading(), equals(HomeLoading()));
        expect(HomeLoaded(mockCategories), equals(HomeLoaded(mockCategories)));
        expect(const HomeError('test'), equals(const HomeError('test')));
      });
    });
  });
}
