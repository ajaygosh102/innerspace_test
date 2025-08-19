import 'package:app/app/app_router.dart';

import 'package:app/app/navigation_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'splash_controller.g.dart';

@riverpod
class SplashController extends _$SplashController {
  @override
  AsyncValue build() {
    return const AsyncValue.loading();
  }

  void initialize() {
    state = const AsyncValue.loading();
    var loggedIn = true;
    Future.delayed(const Duration(seconds: 3), () async {
      if (loggedIn) {
        NavigationService.pushReplacementAll(page: AppRouter.dashBoard);
      }
    });
  }
}
