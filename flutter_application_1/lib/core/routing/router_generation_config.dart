import 'package:go_router/go_router.dart';
import 'package:flutter_application_1/core/routing/app_route.dart';
import 'package:flutter_application_1/screens/introscreens.dart';

class RouterGenerationConfig {
  static GoRouter router = GoRouter(
    initialLocation: AppRoute.introScreen,
    routes: [
      GoRoute(
        path: AppRoute.introScreen,
        builder: (context, state) => const Introscreens(),
      ),
    ],
  );
}
