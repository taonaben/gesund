import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gesund/shared/routes/routes.dart';
import 'package:gesund/shared/theme/app_colors.dart';
import 'package:go_router/go_router.dart';

void main() {
  final container = ProviderContainer();

  final GoRouter router = createRouter(initialRoute: '/');

  runApp(MyApp(router: router));
}

class MyApp extends StatelessWidget {
  final GoRouter router;
  const MyApp({super.key, required this.router});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Gesund',
      theme: ThemeData(primaryColor: AppColors.primaryDark),
      routerConfig: router,
      debugShowCheckedModeBanner: false,
      showPerformanceOverlay: false,
    );
  }
}
