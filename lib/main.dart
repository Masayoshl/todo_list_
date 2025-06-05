import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'package:todo_app/config/theme/cubit/theme_cubit.dart';
import 'package:todo_app/config/router/app_router.dart';
import 'package:todo_app/di/injector.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: kIsWeb
        ? HydratedStorageDirectory.web
        : HydratedStorageDirectory((await getTemporaryDirectory()).path),
  );
  setupDependencies();
  runApp(BlocProvider(create: (context) => ThemeCubit(), child: App()));
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      buildWhen: (previous, current) =>
          previous.theme.brightness != current.theme.brightness,
      builder: (context, state) {
        return MaterialApp(
          theme: state.theme,

          debugShowCheckedModeBanner: false,
          onGenerateRoute: AppRouter().onGenerateRoute,
        );
      },
    );
  }
}
