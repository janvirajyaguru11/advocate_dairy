import 'package:advocate_dairy/global/networking/repository.dart';
import 'package:advocate_dairy/global/widgets/all_widgets.dart';
import 'package:advocate_dairy/global/widgets/common_button.dart';
import 'package:advocate_dairy/global/widgets/common_text_form_filed.dart';
import 'package:advocate_dairy/src/view/to_do_details/model/to_do_details_model.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../src/routes/app_pages.dart';
import '../constants/resource/resources.dart';

import 'package:intl/intl.dart';

import '../utils/logger.dart';

class AddTaskDialog extends StatelessWidget {
  final ToDoDetailsData? task;
  final String dialogTitle;
  final String buttonText;

  AddTaskDialog({
    super.key,
    this.task,
    required this.dialogTitle,
    required this.buttonText,
  });

  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  RxBool caseTransferValueCheck = false.obs;
  Rx<DateTime?> transferDateFroMate = Rx<DateTime?>(null);
  final isLoading = false.obs;

  DateTime today = DateTime.now();

  TextEditingController dateTextField = TextEditingController(),
      dueDateTextField = TextEditingController(),
      detailTextField = TextEditingController(),
      priorityTextField = TextEditingController(),
      titleTextField = TextEditingController();

  final RxString priorityType = ''.obs;
  final Rx<String?> priorityError = Rx<String?>(null);

  final DateFormat dateFormat = DateFormat("dd-MM-yyyy");

  @override
  Widget build(BuildContext context) {
    if (task != null) {
      titleTextField.text = task!.taskTitle ?? '';
      dateTextField.text = task!.date ?? '';
      dueDateTextField.text = task!.dueDate ?? '';
      priorityTextField.text = task!.priority ?? '';
      priorityType.value = task!.priority ?? '';
    }

    return Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
            child: Center(
                child: SingleChildScrollView(
                    child: Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                            color: R.colors.white),
                        margin: EdgeInsets.symmetric(horizontal: 5.h),
                        child:
                            Column(mainAxisSize: MainAxisSize.min, children: [
                          Container(
                              width: double.infinity,
                              padding: EdgeInsets.all(2.h),
                              decoration: BoxDecoration(
                                  color: R.colors.blue,
                                  borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(10),
                                      topRight: Radius.circular(10))),
                              child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    buildText(
                                        text: dialogTitle,
                                        style: R.styles.white_15_400),
                                    InkWell(
                                        onTap: () => Get.back(),
                                        child: Container(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 0.8.h,
                                                vertical: 0.5.h),
                                            decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: R.colors.white),
                                            child: Image.asset(R.icons.cancel,
                                                height: 1.h,
                                                color: R.colors.blue)))
                                  ])),
                          Form(
                              key: formKey,
                              child: Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 2.h, vertical: 2.h),
                                  child: Column(children: [
                                    buildDate(context),
                                    SizedBox(height: 2.5.h),
                                    buildDueDate(context),
                                    SizedBox(height: 2.5.h),
                                    buildTitle(),
                                    SizedBox(height: 2.5.h),
                                    buildPriority(),
                                    SizedBox(height: 2.5.h),
                                    buildDetails(),
                                    SizedBox(height: 2.5.h),
                                    buildAddButton(buttonText)
                                  ])))
                        ]))))));
  }

  buildTitle() {
    return CommonTextFormFiled(
        labelText: R.strings.title,
        maxLines: 1,
        textInputAction: TextInputAction.next,
        validator: (value) {
          if ((value == null || value.isEmpty)) {
            return R.strings.validationMsgTitle;
          }
          return null;
        },
        controller: titleTextField);
  }

  buildDetails() {
    return CommonTextFormFiled(
        labelText: R.strings.detail,
        maxLines: 2,
        onFieldSubmitted: (_) {
          if (formKey.currentState!.validate()) Get.back();
        },
        textInputAction: TextInputAction.done,
        validator: (value) {
          if ((value == null || value.isEmpty)) {
            return R.strings.validationMsgDetail;
          }
          return null;
        },
        controller: detailTextField);
  }

  buildPriority() {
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
                      text: R.strings.priority, style: R.styles.grey_15_400),
                  value: priorityType.value.isEmpty ? null : priorityType.value,
                  style: R.styles.black_15_400,
                  items: [R.strings.low, R.strings.medium, R.strings.high]
                      .map((e) => DropdownMenuItem<String>(
                            value: e,
                            child: Text(e),
                          ))
                      .toList(),
                  onChanged: (val) {
                    priorityType.value = val!;
                    priorityTextField.text = val;
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      priorityError.value = R.strings.validationMsgPriority;
                      return R.strings.validationMsgPriority;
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
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: R.colors.white))))
        ]));
  }

/*
  buildAddButton(String buttonText) {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.h),
        child: CommonButton(
            buttonText: buttonText,
            backgroundColor: R.colors.blue,
            onPressed: () {
              if (formKey.currentState!.validate()) {
                addToDo();
                editToDo();
              }
            }));
  }*/

  buildAddButton(String buttonText) {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.h),
        child: CommonButton(
            buttonText: buttonText,
            backgroundColor: R.colors.blue,
            onPressed: () {
              if (formKey.currentState!.validate()) {
                if (task == null) {
                  addToDo();
                } else {
                  editToDo();
                }
              }
            }));
  }

  buildDate(BuildContext context) {
    return CommonTextFormFiled(
        onTap: () {
          showDatePicker(context);
        },
        isReadOnly: true,
        labelText: R.strings.date,
        validator: (value) {
          if (!caseTransferValueCheck.value &&
              (value == null || value.isEmpty)) {
            return R.strings.validationMsgDate;
          }
          return null;
        },
        controller: dateTextField);
  }

  void showDatePicker(BuildContext context) {
    DateTime today = DateTime.now();
    DateTime initialDate = today;
    try {
      if (dateTextField.text.isNotEmpty) {
        final parsedDate = dateFormat.parse(dateTextField.text);
        if (!parsedDate.isBefore(today)) {
          initialDate = parsedDate;
        }
      }
    } catch (e) {
      initialDate = today;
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
                                    dateTextField.text =
                                        dateFormat.format(initialDate);
                                    dueDateTextField.text = dateFormat.format(
                                        initialDate.add(Duration(days: 1)));
                                    Get.back();
                                  },
                                  child: buildText(
                                      text: R.strings.done,
                                      style: R.styles.black_14))
                            ]),
                        SizedBox(height: 0.5.h),
                        SizedBox(
                            height: 25.h,
                            child: StatefulBuilder(
                              builder:
                                  (BuildContext context, StateSetter setState) {
                                return CupertinoDatePicker(
                                    mode: CupertinoDatePickerMode.date,
                                    dateOrder: DatePickerDateOrder.dmy,
                                    minimumDate: today,
                                    initialDateTime: initialDate,
                                    onDateTimeChanged: (value) {
                                      setState(() {
                                        initialDate = DateTime(
                                            value.year, value.month, value.day);
                                      });
                                    });
                              },
                            ))
                      ]))));
        });
  }

  buildDueDate(BuildContext context) {
    return CommonTextFormFiled(
        onTap: () => showDueDatePicker(context),
        isReadOnly: true,
        labelText: R.strings.dueDate,
        validator: (value) {
          if (!caseTransferValueCheck.value &&
              (value == null || value.isEmpty)) {
            return R.strings.validationMsgDueDate;
          }
          return null;
        },
        controller: dueDateTextField);
  }

  void showDueDatePicker(BuildContext context) {
    DateTime today = DateTime.now();
    DateTime initialDate = today;
    try {
      if (dueDateTextField.text.isNotEmpty) {
        final parsed = dateFormat.parse(dueDateTextField.text);
        if (!parsed.isBefore(today)) {
          initialDate = parsed;
        }
      }
    } catch (e) {
      initialDate = today;
    }
    showModalBottomSheet(
        isScrollControlled: true,
        context: context,
        shape: const RoundedRectangleBorder(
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
                                    dueDateTextField.text =
                                        dateFormat.format(initialDate);
                                    Get.back();
                                  },
                                  child: buildText(
                                      text: R.strings.done,
                                      style: R.styles.black_14))
                            ]),
                        SizedBox(height: 0.5.h),
                        SizedBox(
                            height: 25.h,
                            child: StatefulBuilder(builder:
                                (BuildContext context, StateSetter setState) {
                              return CupertinoDatePicker(
                                  mode: CupertinoDatePickerMode.date,
                                  dateOrder: DatePickerDateOrder.dmy,
                                  minimumDate: today,
                                  initialDateTime: initialDate,
                                  onDateTimeChanged: (value) {
                                    setState(() {
                                      initialDate = DateTime(
                                          value.year, value.month, value.day);
                                    });
                                  });
                            }))
                      ]))));
        });
  }

  Future<void> addToDo() async {
    final formState = formKey.currentState;
    if (formState == null || !formState.validate()) {
      return;
    }
    try {
      final apiDateFormat = DateFormat('yyyy-MM-dd');
      String formattedDate =
          apiDateFormat.format(dateFormat.parse(dateTextField.text.trim()));
      String formattedDueDate =
          apiDateFormat.format(dateFormat.parse(dueDateTextField.text.trim()));
      await AppRepository.addToDo(
              date: formattedDate,
              due_date: formattedDueDate,
              task_title: titleTextField.text.trim(),
              priority: priorityTextField.text.trim(),
              description: detailTextField.text.trim())
          .then((value) {
        isLoading.value = false;
        if (value.status == 1 && value.data != null) {
          Fluttertoast.showToast(
              msg: value.message ?? 'Add task successful!',
              toastLength: Toast.LENGTH_LONG,
              fontSize: 16.sp,
              backgroundColor: R.colors.blue,
              textColor: R.colors.white);
          Get.offAllNamed(Routes.dashBoardView);
        } else {
          Fluttertoast.showToast(
              msg: value.message ?? 'Something went wrong.',
              toastLength: Toast.LENGTH_LONG,
              gravity: ToastGravity.BOTTOM,
              fontSize: 16.sp,
              backgroundColor: R.colors.lightGreyShade600,
              textColor: R.colors.black);
        }
      });
    } catch (e) {
      isLoading.value = false;
      logPrint('Add to-do failed: $e');
      Fluttertoast.showToast(
          msg: 'Failed to format date. Please select a valid date.',
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.BOTTOM,
          fontSize: 16.sp,
          backgroundColor: R.colors.lightGreyShade600,
          textColor: R.colors.black);
    }
  }

  Future<void> editToDo() async {
    final formState = formKey.currentState;
    if (formState == null || !formState.validate()) {
      return;
    }
    try {
      DateTime date = dateFormat.parse(dateTextField.text.trim());
      DateTime dueDate = dateFormat.parse(dueDateTextField.text.trim());
      final apiDateFormat = DateFormat('yyyy-MM-dd');
      String formattedDate = apiDateFormat.format(date);
      String formattedDueDate = apiDateFormat.format(dueDate);
      await AppRepository.editToDo(
              date: formattedDate,
              due_date: formattedDueDate,
              task_title: titleTextField.value.text.trim(),
              priority: dueDateTextField.value.text.trim(),
              description: detailTextField.value.text.trim(),
              to_do_id: task!.id.toString())
          .then((value) {
        isLoading.value = false;
        if (value.status == 1 && value.data != null) {
          Fluttertoast.showToast(
              msg: value.message ?? 'Edit to do successful!',
              toastLength: Toast.LENGTH_LONG,
              fontSize: 16.sp,
              backgroundColor: R.colors.blue,
              textColor: R.colors.white);
          Get.offAllNamed(Routes.dashBoardView);
        } else {
          Fluttertoast.showToast(
              msg: value.message ?? 'Something went wrong.',
              toastLength: Toast.LENGTH_LONG,
              gravity: ToastGravity.BOTTOM,
              fontSize: 16.sp,
              backgroundColor: R.colors.lightGreyShade600,
              textColor: R.colors.black);
        }
      });
    } catch (e) {
      isLoading.value = false;
      logPrint('Edit to-do failed: $e');
      Fluttertoast.showToast(
          msg: 'Failed to format date. Please select a valid date.',
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.BOTTOM,
          fontSize: 16.sp,
          backgroundColor: R.colors.lightGreyShade600,
          textColor: R.colors.black);
    }
  }
}

/*
  void showDatePicker(BuildContext context) {
    DateTime today = DateTime.now();
    DateTime initialDate = today;
    try {
      if (dateTextField.text.isNotEmpty) {
        final parsedDate = dateFormat.parse(dateTextField.text);
        if (!parsedDate.isBefore(today)) {
          initialDate = parsedDate;
        }
      }
    } catch (e) {
      initialDate = today;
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
                                    dateTextField.text =
                                        dateFormat.format(initialDate);
                                    dueDateTextField.text = dateFormat.format(
                                        initialDate.add(Duration(days: 1)));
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
                                minimumDate: today,
                                initialDateTime: initialDate,
                                onDateTimeChanged: (value) {
                                  initialDate = DateTime(
                                      value.year, value.month, value.day);
                                }))
                      ]))));
        });
  }
*/
/*
  void showDueDatePicker(BuildContext context) {
    DateTime today = DateTime.now();
    DateTime initialDate = today;
    try {
      if (dueDateTextField.text.isNotEmpty) {
        final parsed = dateFormat.parse(dueDateTextField.text);
        if (!parsed.isBefore(today)) {
          initialDate = parsed;
        }
      }
    } catch (e) {
      initialDate = today;
    }
    showModalBottomSheet(
        isScrollControlled: true,
        context: context,
        shape: const RoundedRectangleBorder(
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
                                    dueDateTextField.text =
                                        dateFormat.format(initialDate);
                                    Get.back();
                                  },
                                  child: buildText(
                                      text: R.strings.done,
                                      style: R.styles.black_14))
                            ]),
                        SizedBox(height: 0.5.h),
                        SizedBox(
                            height: 25.h,
                            child: StatefulBuilder(builder:
                                (BuildContext context, StateSetter setState) {
                              return CupertinoDatePicker(
                                  mode: CupertinoDatePickerMode.date,
                                  dateOrder: DatePickerDateOrder.dmy,
                                  minimumDate: today,
                                  initialDateTime: initialDate,
                                  onDateTimeChanged: (value) {
                                    initialDate = DateTime(
                                        value.year, value.month, value.day);
                                  });
                            }))
                      ]))));
        });
  }
*/
/*
  Future<void> editToDo() async {
    final formState = formKey.currentState;
    if (formState == null || !formState.validate()) {
      return;
    }
    await AppRepository.editToDo(
            date: dateTextField.value.text.trim(),
            due_date: dueDateTextField.value.text.trim(),
            task_title: titleTextField.value.text.trim(),
            priority: dueDateTextField.value.text.trim(),
            description: detailTextField.value.text.trim(),
            to_do_id: '')
        .then((value) {
      isLoading.value = false;
      if (value.status == 1 && value.data != null) {
        Fluttertoast.showToast(
            msg: value.message ?? 'Edit to do  successful!',
            toastLength: Toast.LENGTH_LONG,
            fontSize: 16.sp,
            backgroundColor: R.colors.blue,
            textColor: R.colors.white);
        Get.offAllNamed(Routes.dashBoardView);
      } else {
        Fluttertoast.showToast(
            msg: value.message ?? 'Something went wrong.',
            toastLength: Toast.LENGTH_LONG,
            gravity: ToastGravity.BOTTOM,
            fontSize: 16.sp,
            backgroundColor: R.colors.lightGreyShade600,
            textColor: R.colors.black);
      }
    }).onError((error, stackTrace) {
      isLoading.value = false;
      logPrint('Login failed: $error');
    });
  }
*/
/*
  Future<void> addToDo() async {
    final formState = formKey.currentState;
    if (formState == null || !formState.validate()) {
      return;
    }
    await AppRepository.addToDo(
            date: dateTextField.text.trim(),
            due_date: dueDateTextField.text.trim(),
            task_title: titleTextField.text.trim(),
            priority: priorityTextField.text.trim(),
            description: detailTextField.text.trim())
        .then((value) {
      isLoading.value = false;
      if (value.status == 1 && value.data != null) {
        Fluttertoast.showToast(
            msg: value.message ?? 'Add task successful!',
            toastLength: Toast.LENGTH_LONG,
            fontSize: 16.sp,
            backgroundColor: R.colors.blue,
            textColor: R.colors.white);
        Get.offAllNamed(Routes.dashBoardView);
      } else {
        Fluttertoast.showToast(
            msg: value.message ?? 'Something went wrong.',
            toastLength: Toast.LENGTH_LONG,
            gravity: ToastGravity.BOTTOM,
            fontSize: 16.sp,
            backgroundColor: R.colors.lightGreyShade600,
            textColor: R.colors.black);
      }
    }).onError((error, stackTrace) {
      isLoading.value = false;
      logPrint('Add to-do failed: $error');
    });
  }
*/
