import 'package:gesund/features/home/views/home.dart';
import 'package:go_router/go_router.dart';

GoRouter createRouter({required String initialRoute}) {
  return GoRouter(
    initialLocation: initialRoute,
    routes: [
      GoRoute(
        path: "/",
        name: "home",
        builder: (context, state) => const Home(),
      ),
    ],
  );
}
