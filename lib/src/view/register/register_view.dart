import 'package:advocate_dairy/global/widgets/all_widgets.dart';
import 'package:advocate_dairy/src/view/register/register_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/widgets/common_button.dart';
import '../../../global/widgets/common_text_form_filed.dart';
import '../../routes/app_pages.dart';

class RegisterView extends GetView<RegisterController> {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: R.colors.white,
        body: SafeArea(
            child: SingleChildScrollView(
                padding: EdgeInsets.all(2.h),
                child: Form(
                    key: controller.formKey,
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 1.h),
                          buildLogo(),
                          SizedBox(height: 2.5.h),
                          buildFirstName(),
                          SizedBox(height: 2.h),
                          buildLastName(),
                          SizedBox(height: 2.h),
                          buildEmail(),
                          SizedBox(height: 2.h),
                          buildMobileNo(),
                          SizedBox(height: 2.h),
                          buildPassword(),
                          SizedBox(height: 2.h),
                          buildConfirmPassword(),
                          SizedBox(height: 3.h),
                          buildRegisterButton(),
                          SizedBox(height: 1.h),
                          buildRowForLogin()
                        ])))));
  }

  buildLogo() {
    return Center(
        child: Image.asset(R.icons.logoBlue, height: 20.h, width: 20.h));
  }

  buildFirstName() {
    return CommonTextFormFiled(
        labelText: R.strings.firstNameHeading,
        controller: controller.firstName,
        maxLines: 1,
        textInputAction: TextInputAction.next,
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]')),
        ],
        validator: (val) =>
            val!.isEmpty ? R.strings.validationMsgEnterFirstName : null);
  }

  buildLastName() {
    return CommonTextFormFiled(
        labelText: R.strings.lastNameHeading,
        controller: controller.lastName,
        maxLines: 1,
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]')),
        ],
        textInputAction: TextInputAction.next,
        validator: (val) =>
            val!.isEmpty ? R.strings.validationMsgEnterLastName : null);
  }

  buildEmail() {
    return CommonTextFormFiled(
        labelText: R.strings.emailHeading,
        controller: controller.email,
        maxLines: 1,
        textInputAction: TextInputAction.next,
        keyboardType: TextInputType.emailAddress,
        validator: (val) {
          if (val == null || val.isEmpty) {
            return R.strings.validationMsgEnterEmail;
          }
          if (!RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(val)) {
            return R.strings.validationMsgInvalidEmail;
          }
          return null;
        },
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9@._-]'))
        ]);
  }

  buildMobileNo() {
    return CommonTextFormFiled(
        labelText: R.strings.mobileNoHeading,
        controller: controller.mobileNo,
        maxLength: 10,
        textInputAction: TextInputAction.next,
        keyboardType: TextInputType.phone,
        validator: (val) {
          if (val == null || val.isEmpty) {
            return R.strings.validationMsgEnterMobileNo;
          }
          if (val.length != 10) {
            return R.strings.validationMsgForCorrect10DigitNumber;
          }
          return null;
        },
        inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9]'))]);
  }

  buildPassword() {
    return Obx(() => CommonTextFormFiled(
        labelText: R.strings.password,
        controller: controller.password,
        maxLines: 1,
        obscureText: controller.isPasswordObscured.value,
        suffixIcon: IconButton(
            icon: Image.asset(
                controller.isPasswordObscured.value
                    ? R.icons.eyeClose
                    : R.icons.eyeOpen,
                color: R.colors.grey,
                height: 5.h,
                width: 5.w),
            onPressed: () {
              controller.isPasswordObscured.value =
                  !controller.isPasswordObscured.value;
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
        onFieldSubmitted: (_) {
          if (controller.formKey.currentState!.validate()) {
            Get.toNamed(Routes.loginView);
          }
        },
        textInputAction: TextInputAction.done,
        validator: (val) {
          if (val!.isEmpty) {
            return R.strings.validationMsgPassword;
          }
          if (val != controller.password.text) {
            return R.strings.hintTextPasswordAndConfirm;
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

  buildRegisterButton() {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 3.h),
        child: CommonButton(
            buttonText: R.strings.register,
            backgroundColor: R.colors.blue,
            textColor: R.colors.white,
            onPressed: () {
              if (controller.formKey.currentState!.validate()) {
                controller.goToHome();
              }
            }));
  }

  buildRowForLogin() {
    return Row(mainAxisAlignment: MainAxisAlignment.center, children: [
      buildText(
          text: R.strings.alreadyHaveAccount, style: R.styles.grey_15_400),
      TextButton(
          onPressed: controller.goToHome,
          child: buildText(text: R.strings.login, style: R.styles.blue_15_600))
    ]);
  }
}
