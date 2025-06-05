import 'package:flutter/material.dart';
import 'package:todo_app/config/router/app_routes.dart';

import 'package:todo_app/features/category/ui/page/category_page.dart';
import 'package:todo_app/features/home/ui/page/home_page.dart';

class AppRouter {
  Route<Object> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home:
        return MaterialPageRoute(
          builder: (_) {
            return HomePage();
          },
        );
      case AppRoutes.category:
        return MaterialPageRoute(
          builder: (_) {
            final categoryId = settings.arguments as int;
            return CategoryPage(categoryId: categoryId);
          },
        );

      default:
        const widget = Text('Navigation Error!!!');
        return MaterialPageRoute(builder: (context) => widget);
    }
  }
}
