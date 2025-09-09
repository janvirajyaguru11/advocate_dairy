import 'dart:io';

import 'package:advocate_dairy/src/view/edit_associate/edit_associate_controller.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/dialog/image_picker_dialog.dart';
import '../../../global/widgets/all_widgets.dart';
import '../../../global/widgets/common_app_bar.dart';
import '../../../global/widgets/common_button.dart';
import '../../../global/widgets/common_text_form_filed.dart';

class EditAssociateView extends GetView<EditAssociateController> {
  const EditAssociateView({super.key});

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
                          buildProfileImageCenter(
                              controller.profilePictureImage),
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
                          SizedBox(height: 2.h),
                          buildAlternativeMobileNo(),
                          SizedBox(height: 2.h),
                          buildDateOfBirth(context),
                          SizedBox(height: 2.h),
                          buildMaritalStatus(),
                          SizedBox(height: 2.h),
                          buildText(
                              text: R.strings.gender,
                              style: R.styles.black_15_400),
                          buildGenderSelection(context),
                          SizedBox(height: 2.h),
                          buildAddress(),
                          SizedBox(height: 2.h),
                          buildState(),
                          SizedBox(height: 2.h),
                          buildCity(),
                          SizedBox(height: 2.h),
                          buildZipCode(),
                          SizedBox(height: 2.h),
                          buildDepartment(),
                          SizedBox(height: 2.h),
                          buildDesignation(),
                          SizedBox(height: 4.h),
                          updateButton()
                        ])))));
  }

  buildProfileImageCenter(Rx<File?> file) {
    return InkWell(
        onTap: () {
          showImageSourceDialog(Get.context!, (pickedFile) {
            file.value = pickedFile;
          });
        },
        child: Obx(() => Center(
            child: CircleAvatar(
                radius: 7.h,
                backgroundColor: R.colors.white,
                child: Container(
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border:
                            Border.all(color: R.colors.black, width: 0.2.w)),
                    child: CircleAvatar(
                        radius: 7.h,
                        backgroundColor: R.colors.white,
                        backgroundImage: file.value != null
                            ? FileImage(file.value!)
                            : AssetImage(R.icons.userProfileIcon)
                                as ImageProvider))))));
  }

  void showImageSourceDialog(
    BuildContext context,
    Function(File) onImagePickedCallback,
  ) {
    showDialog(
        context: context,
        builder: (ctx) =>
            ImagePickerDialog(onImagePicked: onImagePickedCallback));
  }

  buildMaritalStatus() {
    return Obx(() =>
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          DropdownButtonHideUnderline(
              child: DropdownButtonFormField2<String>(
                  isExpanded: true,
                  decoration: InputDecoration(
                      contentPadding: EdgeInsets.zero,
                      errorStyle: TextStyle(color: R.colors.darkRed),
                      border:
                          UnderlineInputBorder(borderSide: BorderSide.none)),
                  hint: buildText(
                      text: R.strings.maritalStatus,
                      style: R.styles.grey_15_400),
                  value: controller.priorityType.value.isEmpty
                      ? null
                      : controller.priorityType.value,
                  style: R.styles.black_15_400,
                  items: [
                    R.strings.married,
                    R.strings.unMarried,
                    R.strings.widowed,
                    R.strings.separated,
                    R.strings.divorce
                  ]
                      .map((e) => DropdownMenuItem<String>(
                            value: e,
                            child: Text(e),
                          ))
                      .toList(),
                  onChanged: (val) {
                    controller.priorityType.value = val!;
                    controller.maritalStatus.text = val;
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      controller.priorityError.value =
                          R.strings.validationMsgMaritalStatus;
                      return R.strings.validationMsgMaritalStatus;
                    } else {
                      controller.priorityError.value = null;
                      return null;
                    }
                  },
                  buttonStyleData: ButtonStyleData(
                      height: 6.h,
                      decoration: BoxDecoration(
                          border: Border.all(
                              color: controller.priorityError.value != null
                                  ? R.colors.darkRed
                                  : R.colors.grey),
                          borderRadius: BorderRadius.circular(8))),
                  dropdownStyleData: DropdownStyleData(
                      maxHeight: 50.h,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: R.colors.white))))
        ]));
  }

  buildGenderSelection(BuildContext context) {
    return Obx(() =>
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(
              spacing: 10.w,
              children: [R.strings.male, R.strings.female, R.strings.other]
                  .map((option) {
                return Row(mainAxisSize: MainAxisSize.min, children: [
                  Radio<String>(
                      value: option,
                      fillColor: WidgetStateProperty.resolveWith<Color>(
                          (Set<WidgetState> states) {
                        if (states.contains(WidgetState.selected)) {
                          return R.colors.blue;
                        }
                        return R.colors.blue;
                      }),
                      groupValue: controller.radioButtonForMaleFemale.value,
                      onChanged: (val) => controller.maleFemaleSelection(val!)),
                  buildText(text: option, style: R.styles.black_14)
                ]);
              }).toList()),
          if (controller.maleFemaleSelectionError.value != null)
            Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: buildText(
                    text: controller.maleFemaleSelectionError.value!,
                    style: R.styles.darkRed_14))
        ]));
  }

  updateButton() {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 3.h),
        child: CommonButton(
            backgroundColor: R.colors.blue,
            textColor: R.colors.white,
            onPressed: () {
              bool isFormValid = controller.formKey.currentState!.validate();
              if (isFormValid) {
                Get.back();
              } else {}
            },
            buttonText: R.strings.update));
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

  buildAlternativeMobileNo() {
    return CommonTextFormFiled(
        labelText: R.strings.alternativeMobileNo,
        controller: controller.alternativeMobileNo,
        maxLength: 10,
        textInputAction: TextInputAction.next,
        inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9]'))],
        keyboardType: TextInputType.numberWithOptions());
  }

  buildState() {
    return CommonTextFormFiled(
        labelText: R.strings.state,
        controller: controller.state,
        textInputAction: TextInputAction.next,
        validator: (val) => val!.isEmpty ? R.strings.validationMsgState : null,
        maxLines: 1);
  }

  buildCity() {
    return CommonTextFormFiled(
        textInputAction: TextInputAction.next,
        labelText: R.strings.city,
        controller: controller.city,
        validator: (val) => val!.isEmpty ? R.strings.validationMsgCity : null,
        maxLines: 1);
  }

  buildAddress() {
    return CommonTextFormFiled(
        textInputAction: TextInputAction.next,
        labelText: '${R.strings.address} ${R.strings.compulsory}',
        controller: controller.address,
        validator: (val) =>
            val!.isEmpty ? R.strings.validationMsgAddress : null,
        maxLines: 1);
  }

  buildZipCode() {
    return CommonTextFormFiled(
        textInputAction: TextInputAction.next,
        labelText: R.strings.zipCode,
        controller: controller.zipCode,
        keyboardType: TextInputType.number,
        validator: (val) {
          if (val == null || val.isEmpty) {
            return R.strings.validationMsgZipCode;
          }
          if (val.length != 6) {
            return R.strings.validationMsgForZipCode6DigitNumber;
          }
          return null;
        },
        maxLength: 6,
        maxLines: 1);
  }

  buildDepartment() {
    return CommonTextFormFiled(
        labelText: R.strings.department,
        controller: controller.department,
        textInputAction: TextInputAction.done,
        validator: (val) =>
            val!.isEmpty ? R.strings.validationMsgDepartment : null,
        maxLines: 1);
  }

  buildDesignation() {
    return CommonTextFormFiled(
        labelText: R.strings.designation,
        controller: controller.designation,
        textInputAction: TextInputAction.done,
        validator: (val) =>
            val!.isEmpty ? R.strings.validationMsgDesignation : null,
        onFieldSubmitted: (_) {
          bool isFormValid = controller.formKey.currentState!.validate();
          if (isFormValid) {
            controller.goToHome();
          }
        },
        maxLines: 1);
  }

  buildDateOfBirth(BuildContext context) {
    return CommonTextFormFiled(
        onTap: () => showBirthDate(context),
        isReadOnly: true,
        labelText: R.strings.birthDate,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return R.strings.validationMsgBirthDate;
          }
          return null;
        },
        controller: controller.dateOfBirth);
  }

  void showBirthDate(BuildContext context) {
    DateTime? selectedDate = controller.birthDateFroMate.value;
    if (selectedDate == null || selectedDate.isBefore(controller.today)) {
      selectedDate = controller.today;
    }
    showModalBottomSheet(
        isScrollControlled: true,
        context: context,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
        builder: (_) {
          return SafeArea(
              child: SingleChildScrollView(
                  child: Container(
                      padding: EdgeInsets.all(1.h),
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                        Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextButton(
                                  onPressed: () => Get.back(),
                                  child: buildText(
                                      text: R.strings.cancel,
                                      style: R.styles.black_14)),
                              Expanded(
                                  child: Center(
                                      child: buildText(
                                          text: R.strings.selectDate,
                                          style: R.styles.black_14))),
                              TextButton(
                                  onPressed: () {
                                    if (selectedDate != null) {
                                      controller.dateOfBirth.text =
                                          DateFormat("dd-MM-yyyy")
                                              .format(selectedDate!);
                                      controller.birthDateFroMate.value =
                                          selectedDate;
                                    }
                                    Get.back();
                                  },
                                  child: buildText(
                                      text: R.strings.done,
                                      style: R.styles.black_14))
                            ]),
                        SizedBox(height: 0.5.h),
                        SizedBox(
                            height: 25.h,
                            child: CupertinoDatePicker(
                                mode: CupertinoDatePickerMode.date,
                                dateOrder: DatePickerDateOrder.dmy,
                                minimumDate: DateTime(1900),
                                maximumDate: DateTime.now(),
                                initialDateTime: selectedDate,
                                onDateTimeChanged: (value) {
                                  selectedDate = value;
                                }))
                      ]))));
        });
  }

  buildAppBar() {
    return PreferredSize(
        preferredSize: Size.fromHeight(6.h),
        child: CommonAppBar(
            title: controller.appBarTitle,
            showBackButton: true,
            titleStyle: R.styles.black_16_600));
  }
}
