import 'package:advocate_dairy/src/view/change_password/change_password_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/widgets/common_app_bar.dart';
import '../../../global/widgets/common_button.dart';
import '../../../global/widgets/common_text_form_filed.dart';

class ChangePasswordView extends GetView<ChangePasswordController> {
  const ChangePasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: R.colors.white,
        appBar: buildAppBar(),
        body: SafeArea(
            child: SingleChildScrollView(
                padding: EdgeInsets.all(2.h),
                child: Form(
                    key: controller.formKey,
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          buildCurrentPassword(),
                          SizedBox(height: 2.h),
                          buildNewPassword(),
                          SizedBox(height: 2.h),
                          buildConfirmPassword(),
                          SizedBox(height: 4.h),
                          buildChangePasswordButton()
                        ])))));
  }

  buildCurrentPassword() {
    return Obx(() => CommonTextFormFiled(
        labelText: R.strings.currentPassword,
        controller: controller.currentPassword,
        maxLines: 1,
        obscureText: controller.isCurrentPasswordObscured.value,
        suffixIcon: IconButton(
            icon: Image.asset(
                controller.isCurrentPasswordObscured.value
                    ? R.icons.eyeClose
                    : R.icons.eyeOpen,
                color: R.colors.grey,
                height: 5.h,
                width: 5.w),
            onPressed: () {
              controller.isCurrentPasswordObscured.value =
                  !controller.isCurrentPasswordObscured.value;
            }),
        textInputAction: TextInputAction.next,
        validator: (val) {
          if (val == null || val.isEmpty) {
            return R.strings.validationMsgPassword;
          }
          if (val.length < 8) {
            return R.strings.validationMsgPasswordLength;
          }
          if (!val.contains(RegExp(r'[A-Z]'))) {
            return R.strings.validationMsgPasswordUpperCase;
          }
          if (!val.contains(RegExp(r'[a-z]'))) {
            return R.strings.validationMsgPasswordLowerCase;
          }
          if (!val.contains(RegExp(r'[0-9]'))) {
            return R.strings.validationMsgPasswordOneDigit;
          }
          if (!val.contains(RegExp(r'[!@#$&*~]'))) {
            return R.strings.validationMsgPasswordSpecialCharacter;
          }
          return null;
        }));
  }

  buildNewPassword() {
    return Obx(() => CommonTextFormFiled(
        labelText: R.strings.newPassword,
        controller: controller.newPassword,
        maxLines: 1,
        obscureText: controller.isNewPasswordObscured.value,
        suffixIcon: IconButton(
            icon: Image.asset(
                controller.isNewPasswordObscured.value
                    ? R.icons.eyeClose
                    : R.icons.eyeOpen,
                color: R.colors.grey,
                height: 5.h,
                width: 5.w),
            onPressed: () {
              controller.isNewPasswordObscured.value =
                  !controller.isNewPasswordObscured.value;
            }),
        textInputAction: TextInputAction.next,
        validator: (val) {
          if (val!.isEmpty) {
            return R.strings.validationMsgPassword;
          }
          if (val == controller.currentPassword.text.trim()) {
            return R.strings.hintTextCurrentAndNew;
          }
          if (val.length < 8) {
            return R.strings.validationMsgPasswordLength;
          }
          if (!val.contains(RegExp(r'[A-Z]'))) {
            return R.strings.validationMsgPasswordUpperCase;
          }
          if (!val.contains(RegExp(r'[a-z]'))) {
            return R.strings.validationMsgPasswordLowerCase;
          }
          if (!val.contains(RegExp(r'[0-9]'))) {
            return R.strings.validationMsgPasswordOneDigit;
          }
          if (!val.contains(RegExp(r'[!@#$&*~]'))) {
            return R.strings.validationMsgPasswordSpecialCharacter;
          }
          return null;
        }));
  }

  buildConfirmPassword() {
    return Obx(() => CommonTextFormFiled(
        labelText: R.strings.confirmPassword,
        controller: controller.confirmPassword,
        maxLines: 1,
        obscureText: controller.isConfirmPasswordObscured.value,
        suffixIcon: IconButton(
            icon: Image.asset(
                controller.isConfirmPasswordObscured.value
                    ? R.icons.eyeClose
                    : R.icons.eyeOpen,
                color: R.colors.grey,
                height: 5.h,
                width: 5.w),
            onPressed: () {
              controller.isConfirmPasswordObscured.value =
                  !controller.isConfirmPasswordObscured.value;
            }),
        textInputAction: TextInputAction.next,
        validator: (val) {
          if (val!.isEmpty) {
            return R.strings.validationMsgPassword;
          }
          if (val != controller.newPassword.text.trim()) {
            return R.strings.hintTextNewAndConfirm;
          }
          if (val.length < 8) {
            return R.strings.validationMsgPasswordLength;
          }
          if (!val.contains(RegExp(r'[A-Z]'))) {
            return R.strings.validationMsgPasswordUpperCase;
          }
          if (!val.contains(RegExp(r'[a-z]'))) {
            return R.strings.validationMsgPasswordLowerCase;
          }
          if (!val.contains(RegExp(r'[0-9]'))) {
            return R.strings.validationMsgPasswordOneDigit;
          }
          if (!val.contains(RegExp(r'[!@#$&*~]'))) {
            return R.strings.validationMsgPasswordSpecialCharacter;
          }
          return null;
        }));
  }

  buildChangePasswordButton() {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 3.h),
        child: CommonButton(
            buttonText: R.strings.changePassword,
            backgroundColor: R.colors.blue,
            textColor: R.colors.white,
            onPressed: () {
              if (controller.formKey.currentState!.validate()) {
                controller.changePassword();
              }
            }));
  }

  buildAppBar() {
    return PreferredSize(
        preferredSize: Size.fromHeight(6.h),
        child: CommonAppBar(
            title: R.strings.changePassword,
            showBackButton: true,
            titleStyle: R.styles.black_15_600));
  }
}
