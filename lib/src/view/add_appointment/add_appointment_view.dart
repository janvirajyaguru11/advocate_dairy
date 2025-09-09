import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/widgets/all_widgets.dart';
import '../../../global/widgets/common_app_bar.dart';
import '../../../global/widgets/common_button.dart';
import '../../../global/widgets/common_text_form_filed.dart';
import '../../routes/app_pages.dart';
import 'add_appointment_controller.dart';

class AddAppointmentView extends GetView<AddAppointmentController> {
  const AddAppointmentView({super.key});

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
                          buildRadioButtonNewClientExistingClient(),
                          SizedBox(height: 1.h),
                          buildChangeTexBox(),
                          SizedBox(height: 2.h),
                          buildClientMobileNo(),
                          SizedBox(height: 2.h),
                          buildDate(context),
                          SizedBox(height: 2.h),
                          buildTime(context),
                          SizedBox(height: 2.h),
                          buildStatus(),
                          SizedBox(height: 2.h),
                          buildNote(),
                          SizedBox(height: 4.h),
                          buildAddButton()
                        ])))));
  }

  buildChangeTexBox() {
    return Obx(() {
      return controller.radioButtonForNewClientExistingClient.value ==
              R.strings.newClient
          ? buildNewClient()
          : buildClientName();
    });
  }

  buildNewClient() {
    return CommonTextFormFiled(
        labelText: R.strings.newClientHeading,
        controller: controller.newClient,
        maxLines: 1,
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]'))
        ],
        textInputAction: TextInputAction.next,
        validator: (val) {
          if (controller.radioButtonForNewClientExistingClient.value ==
              R.strings.newClient) {
            return val!.isEmpty
                ? R.strings.validationMsgEnterNewClientName
                : null;
          }
          return null;
        });
  }

  buildClientName() {
    return CommonTextFormFiled(
        labelText: R.strings.clientNameHeading,
        controller: controller.clientName,
        maxLines: 1,
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]'))
        ],
        textInputAction: TextInputAction.next,
        validator: (val) {
          if (controller.radioButtonForNewClientExistingClient.value ==
              R.strings.existingClient) {
            return val!.isEmpty
                ? R.strings.validationMsgEnterExistingClientName
                : null;
          }
          return null;
        });
  }




  buildRadioButtonNewClientExistingClient() {
    return Obx(() {
      return Row(children: [
        Expanded(
            child: RadioListTile<String>(
                value: R.strings.newClient,
                fillColor: WidgetStateProperty.resolveWith<Color>(
                    (Set<WidgetState> states) {
                  if (states.contains(WidgetState.selected)) {
                    return R.colors.blue;
                  }
                  return R.colors.blue;
                }),
                groupValue:
                    controller.radioButtonForNewClientExistingClient.value,
                title: buildText(
                    text: R.strings.newClient, style: R.styles.black_14),
                onChanged: (value) {
                  controller.radioButtonForNewClientExistingClient.value =
                      value!;
                  controller.clientName.clear();
                  controller.formKey.currentState?.validate();
                })),
        Expanded(
            child: RadioListTile<String>(
                activeColor: R.colors.blue,
                value: R.strings.existingClient,
                fillColor: WidgetStateProperty.resolveWith<Color>(
                    (Set<WidgetState> states) {
                  if (states.contains(WidgetState.selected)) {
                    return R.colors.blue;
                  }
                  return R.colors.blue;
                }),
                groupValue:
                    controller.radioButtonForNewClientExistingClient.value,
                title: buildText(
                    text: R.strings.existingClient, style: R.styles.black_14),
                onChanged: (value) {
                  controller.radioButtonForNewClientExistingClient.value =
                      value!;
                  controller.newClient.clear();
                  controller.formKey.currentState?.validate();
                }))
      ]);
    });
  }

  buildAddButton() {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 3.h),
        child: CommonButton(
            backgroundColor: R.colors.blue,
            textColor: R.colors.white,
            onPressed: () {
              bool isFormValid = controller.formKey.currentState!.validate();
              if (isFormValid) {
                controller.addAppointment();
              }
            },
            buttonText: R.strings.add));
  }

  buildStatus() {
    return CommonTextFormFiled(
      labelText: R.strings.statusHeading,
      controller: controller.status,
      maxLines: 1,
      isReadOnly: true,
      textInputAction: TextInputAction.next,
      onTap: () {
        Get.toNamed(Routes.selectStatusView)?.then((value) {
          if (value != null) {
            controller.status.text = value;
          }
        });
      },
      validator: (val) =>
          val!.isEmpty ? R.strings.validationMsgEnterStatus : null,
    );
  }

  buildNote() {
    return CommonTextFormFiled(
        labelText: R.strings.noteHeading,
        controller: controller.note,
        maxLines: 1,
        textInputAction: TextInputAction.next,
        validator: (val) =>
            val!.isEmpty ? R.strings.validationMsgEnterNote : null);
  }

  buildClientMobileNo() {
    return CommonTextFormFiled(
        labelText: R.strings.clientMobileNoHeading,
        controller: controller.clientMobileNo,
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

  buildDate(BuildContext context) {
    return CommonTextFormFiled(
        onTap: () => showDatePicker(context),
        isReadOnly: true,
        labelText: R.strings.date,
        validator: (value) {
          if (!controller.caseTransferValueCheck.value &&
              (value == null || value.isEmpty)) {
            return R.strings.validationMsgDate;
          }
          return null;
        },
        controller: controller.date);
  }

  void showDatePicker(BuildContext context) {
    DateTime? selectedDate = controller.transferDateFroMate.value;
    selectedDate ??= controller.today;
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
                                      controller.date.text =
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
                                initialDateTime: selectedDate,
                                onDateTimeChanged: (value) {
                                  selectedDate = value;
                                }))
                      ]))));
        });
  }

  buildTime(BuildContext context) {
    return CommonTextFormFiled(
        onTap: () => showTransferTimePicker(context),
        isReadOnly: true,
        labelText: R.strings.time,
        controller: controller.time,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return R.strings.validationMsgSelectTime;
          }
          return null;
        });
  }

  void showTransferTimePicker(BuildContext context) {
    DateTime selectedTime = DateTime.now();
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
                                          text: R.strings.selectTime,
                                          style: R.styles.black_14))),
                              TextButton(
                                  onPressed: () {
                                    final formattedTime = DateFormat('hh:mm a')
                                        .format(selectedTime);
                                    controller.time.text = formattedTime;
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
                                mode: CupertinoDatePickerMode.time,
                                initialDateTime: selectedTime,
                                use24hFormat: false,
                                onDateTimeChanged: (DateTime value) {
                                  selectedTime = value;
                                }))
                      ]))));
        });
  }

  buildAppBar() {
    return PreferredSize(
        preferredSize: Size.fromHeight(6.h),
        child: CommonAppBar(
            title: R.strings.addAppointment,
            showBackButton: true,
            titleStyle: R.styles.black_16_600));
  }
}

/* buildNewClient() {
    return CommonTextFormFiled(
        labelText: R.strings.newClientHeading,
        controller: controller.newClient,
        maxLines: 1,
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]'))
        ],
        textInputAction: TextInputAction.next,
        validator: (val) {
          if (controller.radioButtonForNewClientExistingClient.value ==
              R.strings.newClient) {
            return val!.isEmpty
                ? R.strings.validationMsgEnterNewClientName
                : null;
          }
          return null;
        });
  }

  buildClientName() {
    return CommonTextFormFiled(
        labelText: R.strings.clientNameHeading,
        controller: controller.clientName,
        maxLines: 1,
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]'))
        ],
        textInputAction: TextInputAction.next,
        validator: (val) {
          if (controller.radioButtonForNewClientExistingClient.value ==
              R.strings.existingClient) {
            return val!.isEmpty
                ? R.strings.validationMsgEnterExistingClientName
                : null;
          }
          return null;
        });
  }*/

/*
  buildRadioButtonNewClientExistingClient() {
    return Obx(() {
      return Row(children: [
        Expanded(
            child: RadioListTile<String>(
                value: R.strings.newClient,
                fillColor: WidgetStateProperty.resolveWith<Color>(
                    (Set<WidgetState> states) {
                  if (states.contains(WidgetState.selected)) {
                    return R.colors.blue;
                  }
                  return R.colors.blue;
                }),
                groupValue:
                    controller.radioButtonForNewClientExistingClient.value,
                title: buildText(
                    text: R.strings.newClient, style: R.styles.black_14),
                onChanged: (value) {
                  controller.radioButtonForNewClientExistingClient.value =
                      value!;
                })),
        Expanded(
            child: RadioListTile<String>(
                activeColor: R.colors.blue,
                value: R.strings.existingClient,
                fillColor: WidgetStateProperty.resolveWith<Color>(
                    (Set<WidgetState> states) {
                  if (states.contains(WidgetState.selected)) {
                    return R.colors.blue;
                  }
                  return R.colors.blue;
                }),
                groupValue:
                    controller.radioButtonForNewClientExistingClient.value,
                title: buildText(
                    text: R.strings.existingClient, style: R.styles.black_14),
                onChanged: (value) {
                  controller.radioButtonForNewClientExistingClient.value =
                      value!;
                }))
      ]);
    });
  }
*/

/*  buildAddButton() {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 3.h),
        child: CommonButton(
            backgroundColor: R.colors.blue,
            textColor: R.colors.white,
            onPressed: () {
              bool isFormValid = controller.formKey.currentState!.validate();
              if (isFormValid) {
                controller.goToHome();
              }
            },
            buttonText: R.strings.add));
  }*/
