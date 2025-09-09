import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/networking/repository.dart';
import '../../../global/utils/logger.dart';
import '../../routes/app_pages.dart';

/*
class ChangePasswordController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final isObscured = true.obs;

  TextEditingController currentPassword = TextEditingController(),
      newPassword = TextEditingController(),
      confirmPassword = TextEditingController();

  final oldPasswordTextView = true.obs;
  final newPasswordTextView = true.obs;
  final confirmPasswordTextView = true.obs;

  final oldNewPasswordError = ''.obs;
  final newConfirmPasswordError = ''.obs;

  void goToHome() {
    Get.offAllNamed(Routes.dashBoardView);
  }
}
*/

class ChangePasswordController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final isCurrentPasswordObscured = true.obs;
  final isNewPasswordObscured = true.obs;
  final isConfirmPasswordObscured = true.obs;

  TextEditingController currentPassword = TextEditingController(),
      newPassword = TextEditingController(),
      confirmPassword = TextEditingController();

  final oldNewPasswordError = ''.obs;
  final newConfirmPasswordError = ''.obs;
  final isLoading = false.obs;

  void goToHome() {
    Get.offAllNamed(Routes.dashBoardView);
  }

  Future<void> changePassword() async {
    final formState = formKey.currentState;
    if (formState == null || !formState.validate()) {
      return;
    }
    isLoading.value = true;
    await AppRepository.changePassword(
      old_password: currentPassword.text.trim(),
      confirm_password: confirmPassword.text.trim(),
      new_password: newPassword.text.trim(),
    ).then((value) {
      isLoading.value = false;
      if (value.status == 1 && value.data != null) {
        Fluttertoast.showToast(
            msg: value.message ?? 'change password successful!',
            toastLength: Toast.LENGTH_LONG,
            fontSize: 16.sp,
            backgroundColor: R.colors.blue,
            textColor: R.colors.white);
        Get.offAllNamed(Routes.dashBoardView);
      } else {
        Fluttertoast.showToast(
            msg: value.message ?? 'Something went wrong.',
            toastLength: Toast.LENGTH_LONG,
            gravity: ToastGravity.BOTTOM,
            fontSize: 16.sp,
            backgroundColor: R.colors.lightGreyShade600,
            textColor: R.colors.black);
      }
    }).onError((error, stackTrace) {
      isLoading.value = false;
      logPrint('Login failed: $error');
    });
  }
}
