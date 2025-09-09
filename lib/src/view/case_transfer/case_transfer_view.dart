import 'package:advocate_dairy/global/widgets/all_widgets.dart';
import 'package:advocate_dairy/src/view/case_transfer/case_transfer_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/widgets/common_app_bar.dart';
import '../../../global/widgets/common_button.dart';
import '../../../global/widgets/common_text_form_filed.dart';

class CaseTransferView extends GetView<CaseTransferController> {
  const CaseTransferView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: R.colors.white,
        appBar: buildAppBar(),
        body: SafeArea(
            child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 2.h),
                child: Form(
                    key: controller.formKey,
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 2.5.h),
                          buildCourtNo(),
                          SizedBox(height: 2.h),
                          buildSelectJudgeType(),
                          SizedBox(height: 2.h),
                          buildJudgeName(),
                          SizedBox(height: 2.h),
                          buildTransferDate(context),
                          SizedBox(height: 4.h),
                          buildSubmitButton()
                        ])))));
  }

  buildCourtNo() {
    return CommonTextFormFiled(
        labelText: R.strings.courtNo,
        controller: controller.courtNo,
        maxLines: 1,
        textInputAction: TextInputAction.next,
        validator: (val) =>
            val!.isEmpty ? R.strings.validationMsgCourtNo : null);
  }

  buildSelectJudgeType() {
    return CommonTextFormFiled(
        labelText: R.strings.selectJudgeType,
        controller: controller.selectJudgeType,
        maxLines: 1,
        textInputAction: TextInputAction.next,
        validator: (val) =>
            val!.isEmpty ? R.strings.validationMsgSelectJudgeType : null);
  }

  buildJudgeName() {
    return CommonTextFormFiled(
        labelText: R.strings.judgeName,
        controller: controller.judgeName,
        maxLines: 1,
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]'))
        ],
        textInputAction: TextInputAction.next,
        validator: (val) =>
            val!.isEmpty ? R.strings.validationMsgEnterJudgeName : null);
  }

  buildAppBar() {
    return PreferredSize(
        preferredSize: Size.fromHeight(6.h),
        child: CommonAppBar(
            title: R.strings.caseTransfer,
            showBackButton: true,
            titleStyle: R.styles.black_16_600));
  }

  buildTransferDate(BuildContext context) {
    return CommonTextFormFiled(
        onTap: () => showTransferDatePicker(context),
        isReadOnly: true,
        labelText: R.strings.transferDateHint,
        validator: (value) {
          if (!controller.caseTransferValueCheck.value &&
              (value == null || value.isEmpty)) {
            return R.strings.validationMsgTransferDate;
          }
          return null;
        },
        controller: controller.transferDate);
  }

  buildSubmitButton() {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 3.h),
        child: CommonButton(
            backgroundColor: R.colors.blue,
            textColor: R.colors.white,
            onPressed: () {
              bool isFormValid = controller.formKey.currentState!.validate();
              if (isFormValid) {
                controller.goToHome();
              } else {}
            },
            buttonText: R.strings.submit));
  }

  void showTransferDatePicker(BuildContext context) {
    DateTime? selectedDate = controller.transferDateFroMate.value;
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
                      padding: EdgeInsets.all(15),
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
                                      controller.transferDate.text =
                                          DateFormat("dd-MM-yyyy")
                                              .format(selectedDate!);
                                      controller.transferDateFroMate.value =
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
                                minimumDate: controller.today,
                                initialDateTime: selectedDate,
                                onDateTimeChanged: (value) {
                                  selectedDate = value;
                                }))
                      ]))));
        });
  }
}
