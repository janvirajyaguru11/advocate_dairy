import 'package:advocate_dairy/global/widgets/all_widgets.dart';
import 'package:advocate_dairy/global/widgets/common_button.dart';
import 'package:advocate_dairy/src/view/edit_client/edit_client_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/widgets/common_app_bar.dart';
import '../../../global/widgets/common_text_form_filed.dart';

class EditClientView extends GetView<EditClientController> {
  const EditClientView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: buildAppBar(),
        backgroundColor: R.colors.white,
        body: SafeArea(
            child: SingleChildScrollView(
                padding: EdgeInsets.all(2.h),
                child: Form(
                    key: controller.formKey,
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          buildFirstName(),
                          SizedBox(height: 2.h),
                          buildMiddleName(),
                          SizedBox(height: 2.h),
                          buildLastName(),
                          buildRadioButtonForMaleFemale(),
                          SizedBox(height: 1.h),
                          buildEmail(),
                          SizedBox(height: 2.h),
                          buildMobileNo(),
                          SizedBox(height: 2.h),
                          buildAlternativeMobileNo(),
                          SizedBox(height: 2.h),
                          buildState(),
                          SizedBox(height: 2.h),
                          buildCity(),
                          SizedBox(height: 2.h),
                          buildReferenceName(),
                          SizedBox(height: 2.h),
                          buildReferenceNo(),
                          SizedBox(height: 2.h),
                          buildAddMore(),
                          SizedBox(height: 4.h),
                          buildSubmitButton()
                        ])))));
  }

  buildAddMore() {
    return Obx(() => Column(children: [
          Row(children: [
            Expanded(
                child: CheckboxListTile(
                    title: buildText(
                        text: R.strings.addMorePerson,
                        style: R.styles.black_16),
                    activeColor: R.colors.blue,
                    value: controller.addMorePerson.value,
                    onChanged: (val) {
                      controller.addMorePerson.value = val ?? false;
                      if (!controller.addMorePerson.value) {
                        controller.advocateCards.clear();
                      }
                    },
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero)),
            if (controller.addMorePerson.value)
              InkWell(
                  onTap: controller.addAdvocateCard,
                  child: Padding(
                      padding: EdgeInsets.only(right: 0.5.h),
                      child: Container(
                          height: 5.h,
                          width: 5.w,
                          padding: EdgeInsets.symmetric(
                              horizontal: 0.5.h, vertical: 0.5.h),
                          decoration: BoxDecoration(
                              shape: BoxShape.circle, color: R.colors.blue),
                          child: Image.asset(R.icons.add,
                              height: 1.h, color: R.colors.white))))
          ]),
          if (controller.addMorePerson.value) ...[
            buildRadioButtonForSingleAdvocateAndMultiple(),
            ListView.separated(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: controller.advocateCards.length,
                separatorBuilder: (context, index) => SizedBox(height: 2.h),
                itemBuilder: (context, index) {
                  return buildAddAdvocateCardForSingleMultiple(index);
                })
          ]
        ]));
  }

  buildAddAdvocateCardForSingleMultiple(int index) {
    final advocateData = controller.advocateCards[index];
    return Obx(() => Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: R.colors.grey)),
        child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 1.5.h, vertical: 2.h),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              IconButton(
                  icon:
                      Image.asset(R.icons.deleteIcon, height: 5.h, width: 5.w),
                  onPressed: () => controller.removeAdvocateCard(index)),
              if (controller.radioButtonForSingleAdvocateAndMultiple.value ==
                  R.strings.singleAdvocate) ...[
                CommonTextFormFiled(
                    labelText: R.strings.firstNameHeading,
                    controller: advocateData[R.strings.firstName],
                    maxLines: 1),
                SizedBox(height: 2.5.h),
                CommonTextFormFiled(
                    labelText: R.strings.middleNameHeading,
                    controller: advocateData[R.strings.middleName]),
                SizedBox(height: 2.5.h),
                CommonTextFormFiled(
                    labelText: R.strings.lastNameHeading,
                    controller: advocateData[R.strings.lastName],
                    maxLines: 1),
                SizedBox(height: 2.5.h),
                CommonTextFormFiled(
                    labelText: R.strings.mobileNoHeading,
                    controller: advocateData[R.strings.mobileNo],
                    maxLines: 1,
                    maxLength: 10,
                    keyboardType: TextInputType.phone,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9]'))
                    ]),
                SizedBox(height: 2.5.h),
                CommonTextFormFiled(
                    labelText: R.strings.address,
                    controller: advocateData[R.strings.address],
                    maxLines: 1),
              ] else if (controller
                      .radioButtonForSingleAdvocateAndMultiple.value ==
                  R.strings.multipleAdvocate) ...[
                CommonTextFormFiled(
                    labelText: R.strings.firstNameHeading,
                    controller: advocateData[R.strings.firstName],
                    maxLines: 1),
                SizedBox(height: 2.5.h),
                CommonTextFormFiled(
                    labelText: R.strings.middleNameHeading,
                    controller: advocateData[R.strings.middleName],
                    maxLines: 1),
                SizedBox(height: 2.5.h),
                CommonTextFormFiled(
                    labelText: R.strings.lastNameHeading,
                    controller: advocateData[R.strings.lastName],
                    maxLines: 1),
                SizedBox(height: 2.5.h),
                CommonTextFormFiled(
                    labelText: R.strings.mobileNoHeading,
                    controller: advocateData[R.strings.mobileNo],
                    maxLength: 10,
                    keyboardType: TextInputType.phone,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9]'))
                    ]),
                SizedBox(height: 2.5.h),
                CommonTextFormFiled(
                    labelText: R.strings.address,
                    controller: advocateData[R.strings.address],
                    maxLines: 1),
                SizedBox(height: 2.5.h),
                CommonTextFormFiled(
                    labelText: R.strings.advocateName,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]'))
                    ],
                    controller: advocateData[R.strings.advocateName],
                    maxLines: 1)
              ]
            ]))));
  }

  buildFirstName() {
    return CommonTextFormFiled(
        labelText: R.strings.firstName,
        controller: controller.firstName,
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]'))
        ],
        maxLines: 1,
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
        labelText: R.strings.stateHeading,
        controller: controller.state,
        textInputAction: TextInputAction.next,
        maxLines: 1);
  }

  buildCity() {
    return CommonTextFormFiled(
        textInputAction: TextInputAction.next,
        labelText: R.strings.cityHeading,
        controller: controller.city,
        maxLines: 1);
  }

  buildReferenceName() {
    return CommonTextFormFiled(
        textInputAction: TextInputAction.next,
        labelText: R.strings.referenceName,
        controller: controller.referenceName,
        maxLines: 1);
  }

  buildReferenceNo() {
    return CommonTextFormFiled(
        labelText: R.strings.referenceNo,
        controller: controller.referenceNo,
        textInputAction: TextInputAction.done,
        onFieldSubmitted: (_) {
          bool isFormValid = controller.formKey.currentState!.validate();
          if (isFormValid) {
            controller.goToHome();
          }
        },
        maxLines: 1);
  }

  buildRadioButtonForMaleFemale() {
    return Obx(() =>
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(
              spacing: 35.w,
              children: [R.strings.male, R.strings.female].map((option) {
                return Row(mainAxisSize: MainAxisSize.min, children: [
                  Radio<String>(
                      activeColor: R.colors.blue,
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

  buildRadioButtonForSingleAdvocateAndMultiple() {
    return Obx(() =>
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(
              spacing: 5.w,
              children: [R.strings.singleAdvocate, R.strings.multipleAdvocate]
                  .map((option) {
                return Row(mainAxisSize: MainAxisSize.min, children: [
                  Radio<String>(
                      activeColor: R.colors.blue,
                      value: option,
                      groupValue: controller
                          .radioButtonForSingleAdvocateAndMultiple.value,
                      onChanged: (val) =>
                          controller.singleAdvocateAndMultipleSelection(val!)),
                  buildText(text: option, style: R.styles.black_14)
                ]);
              }).toList()),
          if (controller.singleAdvocateAndMultipleSelectionError.value != null)
            Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: buildText(
                    text: controller
                        .singleAdvocateAndMultipleSelectionError.value!,
                    style: R.styles.darkRed_14))
        ]));
  }

  buildSubmitButton() {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 3.h),
        child: CommonButton(
            backgroundColor: R.colors.blue,
            textColor: R.colors.white,
            onPressed: () {
              bool isFormValid = controller.formKey.currentState!.validate();
              bool isMaleFemaleValid = controller.validateMaleFemaleSelection();
              if (isFormValid && isMaleFemaleValid) {
                controller.goToHome();
              }
            },
            buttonText: R.strings.update));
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
