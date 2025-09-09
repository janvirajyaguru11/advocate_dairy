import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../routes/app_pages.dart';

class SplashController extends GetxController {
  final storage = GetStorage();

  @override
  void onInit() {
    Future.delayed(Duration(seconds: 2), checkLoginStatus);
    super.onInit();
  }

  void checkLoginStatus() {
    String? token = storage.read('accessToken');

    if (token != null && token.isNotEmpty) {
      Get.offAllNamed(Routes.dashBoardView);
    } else {
      Get.offAllNamed(Routes.loginView);
    }
  }




}

/*
class SplashController extends GetxController {
  @override
  void onInit() {
    Future.delayed(Duration(seconds: 2), () {
      goToDashboard();
    });
    super.onInit();
  }

  void goToDashboard() {
    String lastRoute = AppSession.getLastRoutes();
    if (lastRoute == Routes.dashBoardView) {
      Get.offAllNamed(Routes.dashBoardView);
    } else {
      Get.offAllNamed(Routes.loginView);
    }
  }
}
*/
