import 'package:advocate_dairy/global/widgets/all_widgets.dart';
import 'package:advocate_dairy/global/widgets/common_text_form_filed.dart';
import 'package:advocate_dairy/src/view/next_date/next_date_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/widgets/common_app_bar.dart';
import '../../../global/widgets/common_button.dart';

class NextDateView extends GetView<NextDateController> {
  const NextDateView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: R.colors.white,
        appBar: buildAppBar(),
        body: SafeArea(
            child: SingleChildScrollView(
                padding: EdgeInsets.all(1.5.h),
                child: Form(
                    key: controller.formKey,
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          buildCheckBoxWithTitle(),
                          SizedBox(height: 1.h),
                          buildSelectStageOfCase(),
                          buildShowTransferDate(context),
                          SizedBox(height: 2.h),
                          buildRemarkHint(),
                          SizedBox(height: 4.5.h),
                          buildSubmitButton()
                        ])))));
  }

  buildCheckBoxWithTitle() {
    return Obx(() => CheckboxListTile(
        value: controller.nextDateCheckValue.value,
        activeColor: R.colors.blue,
        contentPadding: EdgeInsets.zero,
        onChanged: controller.toggleNextDateCheckValue,
        controlAffinity: ListTileControlAffinity.leading,
        //start checkBox
        title: buildText(
            text: R.strings.nextDateCheckBoxName,
            style: R.styles.black_15_400)));
  }

  buildShowTransferDate(BuildContext context) {
    return Obx(() {
      return !controller.nextDateCheckValue.value
          ? Column(
              children: [SizedBox(height: 2.h), buildTransferDate(context)])
          : SizedBox();
    });
  }

  buildSelectStageOfCase() {
    return CommonTextFormFiled(
        labelText: R.strings.selectStageOfCase,
        controller: controller.selectStageOfCase,
        maxLines: 1,
        textInputAction: TextInputAction.next,
        validator: (val) =>
            val!.isEmpty ? R.strings.validationMsgSelectStageOfCase : null);
  }

  buildRemarkHint() {
    return CommonTextFormFiled(
        maxLines: 1,
        labelText: R.strings.remark,
        textInputAction: TextInputAction.done,
        onFieldSubmitted: (_) {
          bool isFormValid = controller.formKey.currentState!.validate();
          if (isFormValid) {
            controller.goToHome();
          }
        },
        controller: controller.remark);
  }

  buildAppBar() {
    return PreferredSize(
        preferredSize: Size.fromHeight(6.h),
        child: CommonAppBar(
            title: R.strings.nextDate,
            showBackButton: true,
            titleStyle: R.styles.black_16_600));
  }

  buildTransferDate(BuildContext context) {
    return CommonTextFormFiled(
        onTap: () => showTransferDatePicker(context),
        isReadOnly: true,
        labelText: R.strings.selectDate,
        validator: (value) {
          if (value == null || value.isEmpty) {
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
                Get.back();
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
