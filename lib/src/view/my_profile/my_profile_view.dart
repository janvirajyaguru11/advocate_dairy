import 'dart:io';

import 'package:advocate_dairy/global/widgets/common_app_bar.dart';
import 'package:advocate_dairy/src/view/my_profile/my_profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/dialog/image_picker_dialog.dart';
import '../../../global/widgets/common_button.dart';
import '../../../global/widgets/common_text_form_filed.dart';

class MyProfileView extends GetView<MyProfileController> {
  const MyProfileView({super.key});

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
                          buildProfileImageCenter(),
                          SizedBox(height: 2.h),
                          buildFirstName(),
                          SizedBox(height: 2.h),
                          buildMiddleName(),
                          SizedBox(height: 2.h),
                          buildLastName(),
                          SizedBox(height: 2.h),
                          buildEmail(),
                          SizedBox(height: 2.h),
                          buildMobileNo(),
                          SizedBox(height: 4.h),
                          buildUpdateButton()
                        ])))));
  }

  buildUpdateButton() {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 3.h),
        child: CommonButton(
            backgroundColor: R.colors.blue,
            textColor: R.colors.white,
            onPressed: () {
              if (controller.formKey.currentState!.validate()) {
                controller.updateProfile();
              }
            },
            buttonText: R.strings.update));
  }

  buildProfileImageCenter() {
    return InkWell(
      onTap: () {
        showImageSourceDialog(Get.context!, (pickedFile) {
          controller.pickedImage.value = pickedFile;
          controller.profileImageUrl.value = '';
        });
      },
      child: Obx(() {
        ImageProvider imageProvider;
        if (controller.pickedImage.value != null) {
          imageProvider = FileImage(controller.pickedImage.value!);
        } else if (controller.profileImageUrl.value.isNotEmpty) {
          imageProvider = NetworkImage(controller.profileImageUrl.value);
        } else {
          imageProvider = AssetImage(R.icons.userProfileIcon);
        }
        return Center(
          child: CircleAvatar(
            radius: 7.h,
            backgroundColor: R.colors.white,
            child: Container(
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: R.colors.black, width: 0.2.w)),
              child: CircleAvatar(
                radius: 7.h,
                backgroundColor: R.colors.white,
                backgroundImage: imageProvider,
              ),
            ),
          ),
        );
      }),
    );
  }

  void showImageSourceDialog(
      BuildContext context, Function(File) onImagePickedCallback) {
    showDialog(
        context: context,
        builder: (ctx) =>
            ImagePickerDialog(onImagePicked: onImagePickedCallback));
  }

  buildFirstName() {
    return CommonTextFormFiled(
        labelText: R.strings.firstName,
        controller: controller.firstName,
        maxLines: 1,
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]')),
        ],
        textInputAction: TextInputAction.next,
        validator: (val) =>
            val!.isEmpty ? R.strings.validationMsgEnterFirstName : null);
  }

  buildMiddleName() {
    return CommonTextFormFiled(
        labelText: R.strings.middleName,
        controller: controller.middleName,
        maxLines: 1,
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]'))
        ],
        textInputAction: TextInputAction.next,
        validator: (val) =>
            val!.isEmpty ? R.strings.validationMsgEnterMiddleName : null);
  }

  buildLastName() {
    return CommonTextFormFiled(
        labelText: R.strings.lastName,
        controller: controller.lastName,
        maxLines: 1,
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]'))
        ],
        textInputAction: TextInputAction.next,
        validator: (val) =>
            val!.isEmpty ? R.strings.validationMsgEnterLastName : null);
  }

  buildEmail() {
    return CommonTextFormFiled(
        labelText: R.strings.email,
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
        labelText: R.strings.mobileNo,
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

  buildAppBar() {
    return PreferredSize(
        preferredSize: Size.fromHeight(6.h),
        child: CommonAppBar(
            title: R.strings.myProfile,
            showBackButton: true,
            titleStyle: R.styles.black_16_600));
  }
}
