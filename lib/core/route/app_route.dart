import 'package:car_store_admin/features/auth/presentation/pages/login_page.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static final route = GoRouter(
    routes: [GoRoute(path: '/', builder: (context, state) => LoginPage())],
  );
}
