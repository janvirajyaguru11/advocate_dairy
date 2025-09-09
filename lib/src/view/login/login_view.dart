import 'package:advocate_dairy/global/widgets/all_widgets.dart';
import 'package:advocate_dairy/src/view/login/login_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/widgets/common_button.dart';
import '../../../global/widgets/common_text_form_filed.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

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
                          SizedBox(height: 12.h),
                          buildLogo(),
                          SizedBox(height: 10.h),
                          buildEmail(),
                          SizedBox(height: 2.h),
                          buildPassword(),
                          SizedBox(height: 2.h),
                          buildForgotPassword(),
                          SizedBox(height: 3.h),
                          buildByLogging(),
                          SizedBox(height: 2.5.h),
                          buildRegisterButton(),
                          SizedBox(height: 1.5.h),
                          buildRowForLogin()
                        ])))));
  }

  buildLogo() {
    return Center(
        child: Image.asset(R.icons.logoBlue, height: 20.h, width: 20.h));
  }

  buildForgotPassword() {
    return Row(mainAxisAlignment: MainAxisAlignment.end, children: [
      buildText(text: R.strings.forgotPassword, style: R.styles.blue_15_600)
    ]);
  }

  buildByLogging() {
    return Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      buildText(style: R.styles.grey_15_400, text: R.strings.byLogging),
      SizedBox(height: 1.h),
      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        InkWell(
            onTap: () {},
            child: buildText(
                text: R.strings.termsAndConditions,
                style: R.styles.blueUnderLine)),
        buildText(text: R.strings.and, style: R.styles.grey_15_400),
        InkWell(
            onTap: () {},
            child: buildText(
                text: R.strings.privacyPolicy, style: R.styles.blueUnderLine))
      ])
    ]);
  }

  buildRegisterButton() {
    return Obx(() {
      if (controller.isLoading.value) {
        return Center(child: CircularProgressIndicator(color: R.colors.blue));
      } else {
        return CommonButton(
            buttonText: R.strings.login,
            backgroundColor: R.colors.blue,
            textColor: R.colors.white,
            onPressed: () {
              if (controller.formKey.currentState!.validate()) {
                controller.login();
              }
            });
      }
    });
  }

  buildRowForLogin() {
    return Row(mainAxisAlignment: MainAxisAlignment.center, children: [
      buildText(text: R.strings.newUser, style: R.styles.grey_15_400),
      TextButton(
          onPressed: controller.goToRegister,
          child:
              buildText(text: R.strings.register, style: R.styles.blue_15_600)),
      TextButton(
          onPressed: controller.company,
          child: buildText(
              text: R.strings.companyDetails, style: R.styles.blue_15_600))
    ]);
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
        /*if (!RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(val)) {
            return R.strings.validationMsgInvalidEmail;
          }*/
        return null;
      },
      // inputFormatters: [
      //   FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9@._-]'))
      // ]
    );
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
          return null;
        }));
  }

  buildTextField() {
    return TextFormField(
        decoration: InputDecoration(
            border: OutlineInputBorder(
                borderSide: BorderSide(color: R.colors.lightGreyShade400))));
  }
}

/*  if (val.length < 8) {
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
          }*/
