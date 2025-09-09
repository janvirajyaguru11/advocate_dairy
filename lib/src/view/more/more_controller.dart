import 'package:advocate_dairy/src/view/my_profile/my_profile_controller.dart';
import 'package:get/get.dart';

import '../../../global/preference/user_preference.dart';
import '../../../global/utils/logger.dart';
import '../login/model/login_model.dart';

class MoreController extends GetxController {
  static MoreController get to => Get.find();

  Rx<LoginData?> loginData = Rx<LoginData?>(null);

  @override
  void onInit() {
    super.onInit();
    loadUser();
    Get.put(MyProfileController());
    // MyProfileController.to.fetchMyProfileList();
  }

  @override
  void onReady() {
    super.onReady();
    MyProfileController.to.fetchMyProfileList();
  }

  void loadUser() {
    final user = AppSession.getLoginData(LoginData());
    loginData.value = user;
    logPrint('Login User Detail : ${user.name}');
  }
}
