import 'package:app/app/palette.dart';

import 'package:app/app/theme_x.dart';
import 'package:app/features/splash/controllers/splash_controller.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/assets.dart';
import '../../../util/ui_helper.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage> {
  bool isLoading = true;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(splashControllerProvider.notifier).initialize();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(Assets.appLogo, fit: BoxFit.cover, height: 80),
            verticalSpaceSX,
            Text(
              'Innerspace',
              style: context.titleLarge().copyWith(fontSize: 24),
            ),

            verticalSpaceMedium,
            isLoading ? const CupertinoActivityIndicator() : Container(),
          ],
        ),
      ),
    );
  }
}
