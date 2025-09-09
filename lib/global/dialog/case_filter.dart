import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../src/view/case/case_controller.dart';
import '../constants/resource/resources.dart';
import '../widgets/all_widgets.dart';
import '../widgets/common_button.dart';
import '../widgets/common_text_form_filed.dart';

var transferDate = TextEditingController();
var transferDateFroMate = Rxn<DateTime>();
Rxn<DateTime> selectedDay = Rxn<DateTime>(DateTime.now());

var today = DateTime.now();
final isLoading = false.obs;
var selectedType = "".obs;
RxString priorityType = RxString('');
Rx<String?> priorityError = Rx<String?>(null);
final CaseController controller = Get.find<CaseController>();

void resetFilter() {
  transferDate.clear();
  transferDateFroMate.value = null;
  selectedType.value = "";
  priorityType.value = "";
}

class CaseFilterBottomSheet {
  void show(BuildContext context) {
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
        builder: (_) {
          return SafeArea(
              child: Container(
                  decoration: BoxDecoration(
                      color: R.colors.white,
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(20))),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Container(
                        height: 6.h,
                        decoration: BoxDecoration(
                            color: R.colors.blue,
                            borderRadius: BorderRadius.vertical(
                                top: Radius.circular(20))),
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 2.h),
                                  child: buildText(
                                      text: R.strings.filter,
                                      style: R.styles.white_16_600)),
                              TextButton(
                                  onPressed: () {
                                    resetFilter();
                                  },
                                  child: buildText(
                                      text: R.strings.reset,
                                      style: R.styles.white_15_400))
                            ])),
                    Padding(
                        padding: EdgeInsets.all(2.h),
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              buildTransferDate(context),
                              SizedBox(height: 2.h),
                              buildSelectType(),
                              SizedBox(height: 3.h),
                              buildApplyButton()
                            ]))
                  ])));
        });
  }

  buildApplyButton() {
    return Obx(() {
      if (isLoading.value) {
        return Center(child: CircularProgressIndicator(color: R.colors.blue));
      } else {
        return Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.h),
            child: CommonButton(
                buttonText: R.strings.add,
                backgroundColor: R.colors.blue,
                textColor: R.colors.white,
                onPressed: () {
                  if (transferDateFroMate.value != null) {
                    controller.selectedDay.value = transferDateFroMate.value;
                  }
                  controller.fetchCaseList();
                  Get.back();
                }));
      }
    });
  }

  buildSelectType() {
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
                      text: R.strings.selectType, style: R.styles.grey_15_400),
                  value: priorityType.value.isEmpty ? null : priorityType.value,
                  style: R.styles.black_15_400,
                  items: [R.strings.petitioner, R.strings.respondent]
                      .map((e) =>
                          DropdownMenuItem<String>(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (val) {
                    priorityType.value = val!;
                    selectedType;
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      priorityError.value = R.strings.validationMsgSelectType;
                      return R.strings.validationMsgSelectType;
                    } else {
                      priorityError.value = null;
                      return null;
                    }
                  },
                  buttonStyleData: ButtonStyleData(
                      height: 6.h,
                      decoration: BoxDecoration(
                          border: Border.all(
                              color: priorityError.value != null
                                  ? R.colors.darkRed
                                  : R.colors.grey),
                          borderRadius: BorderRadius.circular(8))),
                  dropdownStyleData: DropdownStyleData(
                      maxHeight: 50.h,
                      decoration: BoxDecoration(color: R.colors.white))))
        ]));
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
        controller: transferDate);
  }

  void showTransferDatePicker(BuildContext context) {
    DateTime? selectedDate = transferDateFroMate.value;
    if (selectedDate == null || selectedDate.isBefore(today)) {
      selectedDate = today;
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
                                  child: Text(R.strings.cancel,
                                      style: R.styles.black_14)),
                              Expanded(
                                  child: Center(
                                      child: Text(R.strings.selectDate,
                                          style: R.styles.black_14))),
                              TextButton(
                                  onPressed: () {
                                    if (selectedDate != null) {
                                      transferDate.text =
                                          DateFormat("dd-MM-yyyy")
                                              .format(selectedDate!);
                                      transferDateFroMate.value = selectedDate;
                                    }
                                    Get.back();
                                  },
                                  child: Text(R.strings.done,
                                      style: R.styles.black_14))
                            ]),
                        SizedBox(height: 0.5.h),
                        SizedBox(
                            height: 25.h,
                            child: CupertinoDatePicker(
                                mode: CupertinoDatePickerMode.date,
                                dateOrder: DatePickerDateOrder.dmy,
                                initialDateTime: selectedDate,
                                onDateTimeChanged: (value) {
                                  selectedDate = value;
                                }))
                      ]))));
        });
  }
}
