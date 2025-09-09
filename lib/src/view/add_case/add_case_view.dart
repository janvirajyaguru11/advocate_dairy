import 'package:advocate_dairy/global/widgets/all_widgets.dart';
import 'package:advocate_dairy/src/view/add_case/add_case_controller.dart';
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

class AddCaseView extends GetView<AddCaseController> {
  const AddCaseView({super.key});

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
                          buildClient(),
                          SizedBox(height: 2.h),
                          buildRowForClientPosition(),
                          buildRadioButtonPetitionerAndRespondent(),
                          buildCardForPetitionerAndRespondent(),
                          SizedBox(height: 2.h),
                          buildCaseNo(),
                          SizedBox(height: 2.h),
                          buildCaseType(),
                          SizedBox(height: 2.h),
                          buildCaseSubType(),
                          SizedBox(height: 2.h),
                          buildStageOfCase(),
                          SizedBox(height: 2.h),
                          buildText(
                              text: R.strings.casePriority,
                              style: R.styles.black_15_400),
                          SizedBox(height: 0.5.h),
                          buildRadioButtonForCasePriority(),
                          SizedBox(height: 2.h),
                          buildAct(),
                          SizedBox(height: 2.h),
                          buildFillingNumber(),
                          SizedBox(height: 2.h),
                          buildFillDate(context),
                          SizedBox(height: 2.h),
                          buildRegistrationNumber(),
                          SizedBox(height: 2.h),
                          buildRegisterDate(context),
                          SizedBox(height: 2.h),
                          buildFirstHearingDate(context),
                          SizedBox(height: 2.h),
                          buildCnrNumber(),
                          SizedBox(height: 2.h),
                          buildDescription(),
                          SizedBox(height: 2.h),
                          buildPoliceStation(),
                          SizedBox(height: 2.h),
                          buildFirNumber(),
                          SizedBox(height: 2.h),
                          buildFirDate(context),
                          SizedBox(height: 2.h),
                          buildCourtNo(),
                          SizedBox(height: 2.h),
                          buildCourtType(),
                          SizedBox(height: 2.h),
                          buildCourt(),
                          SizedBox(height: 2.h),
                          buildJudgeType(),
                          SizedBox(height: 2.h),
                          buildJudgeName(),
                          SizedBox(height: 2.h),
                          buildRemark(),
                          SizedBox(height: 3.h),
                          buildSubmitButton()
                        ])))));
  }

  buildRowForClientPosition() {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      buildText(text: R.strings.clientPosition, style: R.styles.black_15_400),
      InkWell(
          onTap: () {
            controller.isOtherPartyVisible.value = true;
            controller.addNewOtherParty();
          },
          child: Padding(
              padding: EdgeInsets.only(right: 0.5.h),
              child: Container(
                  height: 5.h,
                  width: 5.w,
                  padding:
                      EdgeInsets.symmetric(horizontal: 0.5.h, vertical: 0.5.h),
                  decoration: BoxDecoration(
                      shape: BoxShape.circle, color: R.colors.blue),
                  child: Image.asset(R.icons.add,
                      height: 1.h, color: R.colors.white))))
    ]);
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

  buildRemark() {
    return CommonTextFormFiled(
        labelText: R.strings.remark,
        textInputAction: TextInputAction.done,
        controller: controller.remark,
        onFieldSubmitted: (_) {
          bool isFormValid = controller.formKey.currentState!.validate();
          if (isFormValid) {
            controller.goToHome();
          }
        },
        maxLines: 1);
  }

  buildJudgeType() {
    return CommonTextFormFiled(
        labelText: R.strings.judgeType,
        controller: controller.judgeType,
        maxLines: 1,
        textInputAction: TextInputAction.next,
        validator: (val) =>
            val!.isEmpty ? R.strings.validationMsgJudgeType : null);
  }

  buildCourt() {
    return CommonTextFormFiled(
        labelText: R.strings.court,
        controller: controller.court,
        maxLines: 1,
        textInputAction: TextInputAction.next,
        validator: (val) => val!.isEmpty ? R.strings.validationMsgCourt : null);
  }

  buildCourtType() {
    return CommonTextFormFiled(
        labelText: R.strings.courtType,
        controller: controller.courtType,
        maxLines: 1,
        textInputAction: TextInputAction.next,
        validator: (val) =>
            val!.isEmpty ? R.strings.validationMsgCourtType : null);
  }

  buildPoliceStation() {
    return CommonTextFormFiled(
        labelText: R.strings.policeStation,
        controller: controller.policeStation,
        textInputAction: TextInputAction.next,
        maxLines: 1);
  }

  buildDescription() {
    return CommonTextFormFiled(
        labelText: R.strings.description,
        controller: controller.description,
        textInputAction: TextInputAction.next,
        maxLines: 1);
  }

  buildFirNumber() {
    return CommonTextFormFiled(
        labelText: R.strings.firNumber,
        textInputAction: TextInputAction.next,
        controller: controller.firNumber,
        maxLines: 1);
  }

  buildCnrNumber() {
    return CommonTextFormFiled(
        labelText: R.strings.cnrNumber,
        controller: controller.cnrNumber,
        textInputAction: TextInputAction.next,
        maxLines: 1);
  }

  buildAct() {
    return CommonTextFormFiled(
        labelText: R.strings.act,
        controller: controller.act,
        maxLines: 1,
        textInputAction: TextInputAction.next,
        validator: (val) => val!.isEmpty ? R.strings.validationMsgAct : null);
  }

  buildStageOfCase() {
    return CommonTextFormFiled(
        labelText: R.strings.stageOfCase,
        controller: controller.stageOfCase,
        maxLines: 1,
        textInputAction: TextInputAction.next,
        validator: (val) =>
            val!.isEmpty ? R.strings.validationMsgStageOfCase : null);
  }

  buildCaseSubType() {
    return CommonTextFormFiled(
        labelText: R.strings.caseSubType,
        controller: controller.caseSubType,
        maxLines: 1,
        textInputAction: TextInputAction.next,
        validator: (val) =>
            val!.isEmpty ? R.strings.validationMsgCaseSubType : null);
  }

  buildFillDate(BuildContext context) {
    return CommonTextFormFiled(
        isReadOnly: true,
        labelText: R.strings.fillingDate,
        controller: controller.fillDateController,
        onTap: () {
          DateTime selectedDate =
              controller.fillDateValue.value ?? DateTime.now();
          showModalBottomSheet(
              context: context,
              shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(20))),
              builder: (_) => SafeArea(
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
                                    controller.setFillDate(selectedDate);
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
                                initialDateTime: selectedDate,
                                onDateTimeChanged: (date) =>
                                    selectedDate = date))
                      ]))));
        },
        validator: (value) {
          if (value == null || value.isEmpty) {
            return R.strings.validationMsgFillingDate;
          }
          return null;
        });
  }

  buildRegisterDate(BuildContext context) {
    return CommonTextFormFiled(
        isReadOnly: true,
        labelText: R.strings.registerDate,
        controller: controller.registerDateController,
        onTap: () {
          DateTime selectedDate =
              controller.registerDateValue.value ?? DateTime.now();
          showModalBottomSheet(
              context: context,
              shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(20))),
              builder: (_) => SafeArea(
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
                                    controller.setRegisterDate(selectedDate);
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
                                initialDateTime: selectedDate,
                                dateOrder: DatePickerDateOrder.dmy,
                                onDateTimeChanged: (date) =>
                                    selectedDate = date))
                      ]))));
        },
        validator: (value) {
          if (value == null || value.isEmpty) {
            return R.strings.validationMsgRegisterDate;
          }
          return null;
        });
  }

  buildFirstHearingDate(BuildContext context) {
    return CommonTextFormFiled(
        isReadOnly: true,
        labelText: R.strings.firstHearingDate,
        controller: controller.hearingDateController,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return R.strings.validationMsgFirstHearingDate;
          }
          DateTime? fill = controller.fillDateValue.value;
          DateTime? reg = controller.registerDateValue.value;
          DateTime? hearing = controller.hearingDateValue.value;
          if (hearing == null) {
            return null;
          }
          DateTime? laterDate = (fill != null && reg != null)
              ? (fill.isAfter(reg) ? fill : reg)
              : (fill ?? reg);
          if (laterDate != null && hearing.isBefore(laterDate)) {
            return '${R.strings.validationMsgGrater} ${DateFormat('dd-MM-yyyy').format(laterDate)}';
          }
          return null;
        },
        onTap: () {
          DateTime? fill = controller.fillDateValue.value;
          DateTime? reg = controller.registerDateValue.value;
          DateTime? minDate;

          if (fill != null && reg != null) {
            minDate = fill.isAfter(reg) ? fill : reg;
          } else {
            minDate = fill ?? reg;
          }
          final minimumDate = minDate != null
              ? DateTime(minDate.year, minDate.month, minDate.day)
              : null;
          DateTime selectedDate = controller.hearingDateValue.value ??
              minimumDate ??
              DateTime.now();
          if (minimumDate != null && selectedDate.isBefore(minimumDate)) {
            selectedDate = minimumDate;
          }
          final normalizedSelectedDate =
              DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
          showModalBottomSheet(
              context: context,
              shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(20))),
              builder: (_) => SafeArea(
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
                                    controller.setHearingDate(selectedDate);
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
                                minimumDate: minimumDate,
                                dateOrder: DatePickerDateOrder.dmy,
                                initialDateTime: normalizedSelectedDate,
                                onDateTimeChanged: (date) =>
                                    selectedDate = date))
                      ]))));
        });
  }

  buildFirDate(BuildContext context) {
    return CommonTextFormFiled(
        isReadOnly: true,
        labelText: R.strings.firDate,
        controller: controller.firDateController,
        onTap: () {
          DateTime? fill = controller.fillDateValue.value;
          DateTime selectedDate =
              controller.firDateValue.value ?? fill ?? DateTime.now();
          if (fill != null && selectedDate.isBefore(fill)) {
            selectedDate = fill;
          }
          showModalBottomSheet(
              context: context,
              shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(20))),
              builder: (_) => SafeArea(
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
                                    controller.setFirDate(selectedDate);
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
                                minimumDate: fill,
                                initialDateTime: selectedDate,
                                dateOrder: DatePickerDateOrder.dmy,
                                onDateTimeChanged: (date) =>
                                    selectedDate = date))
                      ]))));
        },
        validator: (value) {
          DateTime? fill = controller.fillDateValue.value;
          DateTime? fir = controller.firDateValue.value;
          if (fir == null) return R.strings.validationMsgFIRDate;
          if (fill != null && fir.isBefore(fill)) {
            return '${R.strings.validationMsgGrater} ${DateFormat('dd-MM-yyyy').format(fill)}';
          }
          return null;
        });
  }

  buildClient() {
    return CommonTextFormFiled(
        labelText: R.strings.client,
        controller: controller.client,
        maxLines: 1,
        textInputAction: TextInputAction.next,
        validator: (val) =>
            val!.isEmpty ? R.strings.validationMsgEnterClient : null);
  }

  buildCaseNo() {
    return CommonTextFormFiled(
        labelText: R.strings.caseNo,
        controller: controller.caseNo,
        maxLines: 1,
        textInputAction: TextInputAction.next,
        validator: (val) =>
            val!.isEmpty ? R.strings.validationMsgCaseNo : null);
  }

  buildRegistrationNumber() {
    return CommonTextFormFiled(
        labelText: R.strings.registrationNumber,
        controller: controller.registrationNumber,
        maxLines: 1,
        textInputAction: TextInputAction.next,
        validator: (val) =>
            val!.isEmpty ? R.strings.validationMsgRegistrationNumber : null);
  }

  buildFillingNumber() {
    return CommonTextFormFiled(
        labelText: R.strings.fillingNumber,
        maxLines: 1,
        textInputAction: TextInputAction.next,
        controller: controller.fillingNumber,
        validator: (val) =>
            val!.isEmpty ? R.strings.validationMsgFillingNumber : null);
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

  buildCaseType() {
    return CommonTextFormFiled(
        labelText: R.strings.caseType,
        controller: controller.caseType,
        maxLines: 1,
        textInputAction: TextInputAction.next,
        validator: (val) =>
            val!.isEmpty ? R.strings.validationMsgCaseType : null);
  }

  buildSubmitButton() {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 3.h),
        child: CommonButton(
            backgroundColor: R.colors.blue,
            textColor: R.colors.white,
            onPressed: () {
              bool isFormValid = controller.formKey.currentState!.validate();
              bool isMaleFemaleValid = controller.validateCasePriority();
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

  buildRadioButtonForCasePriority() {
    return Obx(() =>
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(
              spacing: 10.w,
              children: [R.strings.high, R.strings.medium, R.strings.low]
                  .map((option) {
                return Row(children: [
                  Radio<String>(
                      value: option,
                      fillColor: WidgetStateProperty.resolveWith<Color>(
                          (Set<WidgetState> states) {
                        if (states.contains(WidgetState.selected)) {
                          return R.colors.blue;
                        }
                        return R.colors.blue;
                      }),
                      groupValue: controller.radioButtonForCasePriority.value,
                      onChanged: (val) => controller.selectCasePriority(val!)),
                  buildText(text: option, style: R.styles.black_14)
                ]);
              }).toList()),
          if (controller.casePriorityError.value != null)
            Padding(
                padding: EdgeInsets.only(top: 8.0),
                child: buildText(
                    text: controller.casePriorityError.value!,
                    style: R.styles.darkRed_14))
        ]));
  }

  buildRadioButtonPetitionerAndRespondent() {
    return Obx(() {
      return Row(children: [
        Expanded(
            child: RadioListTile<String>(
                value: R.strings.petitioner,
                fillColor: WidgetStateProperty.resolveWith<Color>(
                    (Set<WidgetState> states) {
                  if (states.contains(WidgetState.selected)) {
                    return R.colors.blue;
                  }
                  return R.colors.blue;
                }),
                groupValue: controller.radioButtonForClientPosition.value,
                title: buildText(
                    text: R.strings.petitioner, style: R.styles.black_15_400),
                onChanged: (value) {
                  controller.radioButtonForClientPosition.value = value!;
                })),
        SizedBox(width: 1.w),
        Expanded(
            child: RadioListTile<String>(
                activeColor: R.colors.blue,
                value: R.strings.respondent,
                fillColor: WidgetStateProperty.resolveWith<Color>(
                    (Set<WidgetState> states) {
                  if (states.contains(WidgetState.selected)) {
                    return R.colors.blue;
                  }
                  return R.colors.blue;
                }),
                groupValue: controller.radioButtonForClientPosition.value,
                title: buildText(
                    text: R.strings.respondent, style: R.styles.black_15_400),
                onChanged: (value) {
                  controller.radioButtonForClientPosition.value = value!;
                }))
      ]);
    });
  }

  buildCardForPetitionerAndRespondent() {
    return Obx(() {
      if (!controller.isOtherPartyVisible.value) return SizedBox();

      final isPetitioner =
          controller.radioButtonForClientPosition.value == R.strings.petitioner;
      final nameLabel =
          isPetitioner ? R.strings.respondentName : R.strings.petitionerName;
      final advocateLabel = isPetitioner
          ? R.strings.respondentAdvocate
          : R.strings.petitionerAdvocate;

      final showFirstEntry = isPetitioner
          ? controller.hasShownFirstEntryForPetitioner.value
          : controller.hasShownFirstEntryForRespondent.value;

      final list = controller.otherPartyList;

      return Column(children: [
        if (showFirstEntry) ...[
          CommonTextFormFiled(inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]'))
          ], labelText: nameLabel, controller: controller.advocateName),
          SizedBox(height: 1.h),
          CommonTextFormFiled(
              labelText: advocateLabel, controller: controller.advocateNo)
        ],
        ...List.generate(list.length, (index) {
          final item = list[index];
          return Padding(
              padding: EdgeInsets.symmetric(vertical: 1.h),
              child: Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: R.colors.grey)),
                  child: Padding(
                      padding: EdgeInsets.all(2.h),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Align(
                                alignment: Alignment.topRight,
                                child: InkWell(
                                    onTap: () =>
                                        controller.removeOtherParty(index),
                                    child: Image.asset(R.icons.deleteIcon,
                                        height: 2.5.h, width: 2.5.h))),
                            SizedBox(height: 1.5.h),
                            CommonTextFormFiled(
                                inputFormatters: [
                                  FilteringTextInputFormatter.allow(
                                      RegExp(r'[a-zA-Z\s]'))
                                ],
                                labelText: nameLabel,
                                controller: item[R.strings.name]),
                            SizedBox(height: 1.h),
                            CommonTextFormFiled(
                                labelText: advocateLabel,
                                controller: item[R.strings.advocateName])
                          ]))));
        })
      ]);
    });
  }
}
