import 'package:advocate_dairy/src/view/splash/splash_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';

class SplashView extends StatelessWidget {
  SplashView({super.key});

  final SplashController controller = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: R.colors.white,
        body: SafeArea(child: Center(child: centerLogo())));
  }

  centerLogo() {
    return Image.asset(R.icons.appLogo, height: 100.h, width: 100.h);
  }
}
