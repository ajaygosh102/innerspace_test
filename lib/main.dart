import 'package:app/app/app_router.dart';
import 'package:app/app/navigation_service.dart';
import 'package:app/app/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'features/splash/view/splash_page.dart';

void main() async {
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  @override
  Widget build(BuildContext context) {
    final navigationKey = ref.watch(navigationProvider).navigationKey;
    return MaterialApp(
      title: 'InnerSpace',
      theme: AppTheme().theme,
      debugShowCheckedModeBanner: false,
      home: const SplashPage(),
      // home: const Dashboard(),
      navigatorKey: navigationKey,
      onGenerateRoute: (settings) => AppRouter.generateRoute(settings),
    );
  }
}
