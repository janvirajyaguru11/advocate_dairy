import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/networking/repository.dart';
import '../../../global/preference/user_preference.dart';
import '../../../global/utils/logger.dart';
import '../../routes/app_pages.dart';

class LoginController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  TextEditingController password = TextEditingController(),
      email = TextEditingController();

  final isPasswordObscured = true.obs;
  final isConfirmPasswordObscured = true.obs;
  final isLoading = false.obs;

  void goToRegister() {
    Get.toNamed(Routes.imageView);
  }

  void company() {
    Get.toNamed(Routes.companyDetailsView);
  }

  Future<void> login() async {
    final formState = formKey.currentState;
    if (formState == null || !formState.validate()) {
      return;
    }
    isLoading.value = true;
    await AppRepository.loginUser(
      email: email.text.trim(),
      password: password.text.trim(),
      DeviceId: '',
      DeviceModel: '',
      DeviceVersion: 0,
      fcm_token:
          "cw13g5bfb0qwqd-ydcnl7g:apa91bf9cmeilmsdecw2wdxe6umdytcw0rv1xoiu9uiwrathmyivnereeenboifm2ajlfp2ojbn9vcoferyswxmdi1lmecfm9wezqkooiq2zrvfqq7kj8led3ov6v-3ryehs1rxtbk3z",
    ).then((value) {
      isLoading.value = false;
      // if (value.status == 1 && value.data?.accessToken?.isNotEmpty == true) {
      if (value.status == 1 &&
          value.data != null &&
          value.data!.accessToken?.isNotEmpty == true) {
        AppSession.setToken(value.data!.accessToken!);
        AppSession.setLoginData(value.data!);
        AppRepository.init();
        Fluttertoast.showToast(
            msg: value.message ?? 'Login successful!',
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

/*
  void login() async {
    final formState = formKey.currentState;
    if (formState == null || !formState.validate()) {
      return;
    }
    isLoading.value = true;
    String username = email.text.trim();
    String passwordText = password.text.trim();
    try {
      String platform = Platform.isAndroid ? 'android' : 'ios';
      String deviceModel = '';
      String deviceId = '';
      int deviceVersion = 0;
      String fcmToken =
          'cw13G5bfb0QWqd-ydcNL7g:APA91bF9cMeilmSdECw2wdXE6uMdYTCw0RV1XoiU9UiWRATHMyIvnEREeEnBoifm2aJlFP2OJBN9VCofeRyswxmDI1LMEcFM9WezQKoOiQ2zRVFqq7Kj8led3oV6V-3ryeHs1RXTBK3Z';

      LoginModel user = await AppRepository.loginUser(username, passwordText,
          platform, deviceModel, deviceId, deviceVersion, fcmToken);
      if (user.status == 1 && user.data?.accessToken?.isNotEmpty == true) {
        Fluttertoast.showToast(
            msg: user.message ?? 'Login successful!',
            toastLength: Toast.LENGTH_LONG,
            fontSize: 16.sp,
            backgroundColor: R.colors.blue,
            textColor: R.colors.white);
        Get.offAllNamed(Routes.dashBoardView);
      } else {
        Fluttertoast.showToast(
            msg: user.message ?? 'Something went wrong.',
            toastLength: Toast.LENGTH_LONG,
            gravity: ToastGravity.BOTTOM,
            fontSize: 16.sp,
            backgroundColor: R.colors.lightGreyShade600,
            textColor: R.colors.black);
      }
    } on DioException catch (e) {
      String errorMessage = R.strings.loginFailedMsg;
      if (e.response != null && e.response!.data is Map) {
        errorMessage = e.response!.data['message'] ?? errorMessage;
      } else if (e.type == DioExceptionType.connectionError) {
        errorMessage = R.strings.noInternetConnection;
      }
      Fluttertoast.showToast(
          msg: errorMessage,
          toastLength: Toast.LENGTH_LONG,
          backgroundColor: R.colors.lightGreyShade600,
          textColor: R.colors.black);
      logPrint('Login failed: $e');
    } finally {
      isLoading.value = false;
    }
  }
*/
