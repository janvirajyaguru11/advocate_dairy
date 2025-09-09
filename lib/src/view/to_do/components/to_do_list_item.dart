import 'package:advocate_dairy/src/view/to_do/to_do_controller.dart';
import 'package:advocate_dairy/global/widgets/all_widgets.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../../../global/constants/resource/resources.dart';
import '../model/to_do_model.dart';

class ToDoListItem extends StatelessWidget {
  final ToDoList toDoData;
  final int index;
  final ToDoController controller;

  const ToDoListItem(
      {super.key,
      required this.index,
      required this.controller,
      required this.toDoData});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.only(right: 1.5.h),
        child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
          Expanded(
              flex: 2,
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                        (toDoData.priority ?? 'Low') == R.strings.low
                            ? R.icons.orangeCircle
                            : (toDoData.priority ?? 'Low') == R.strings.medium
                                ? R.icons.greenCircle
                                : R.icons.darkRedCircle,
                        width: 3.5.w,
                        height: 2.5.h),
                    SizedBox(height: 0.5.h),
                    buildText(
                        text: toDoData.priority ?? 'Low',
                        style: (toDoData.priority ?? 'Low') == R.strings.low
                            ? R.styles.orange_14
                            : (toDoData.priority ?? 'Low') == R.strings.medium
                                ? R.styles.green_14
                                : R.styles.darkRed_14)
                  ])),
          Expanded(
              flex: 3,
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildText(
                        text: toDoData.taskTitle ?? 'No Title',
                        style: R.styles.black_16_600),
                    if (toDoData.description?.isNotEmpty == true) ...[
                      SizedBox(height: 1.h),
                      buildText(
                          text: toDoData.description!,
                          style: R.styles.grey_15_400)
                    ]
                  ])),
          Expanded(
              flex: 2,
              child:
                  Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                buildText(
                    text: R.strings.dueDateWithOutSign,
                    style: R.styles.grey_15_400),
                SizedBox(height: 0.75.h),
                buildText(
                    text: toDoData.dueDate != null
                        ? DateFormat('dd-MM-yyyy').format(
                            DateFormat('dd-MM-yyyy').parse(toDoData.dueDate!))
                        : 'N/A',
                    style: R.styles.grey_15_400),
                SizedBox(height: 0.75.h),
                buildText(
                    text: toDoData.status ?? '',
                    style: R.styles.font14_400.copyWith(
                        color: (toDoData.status ?? '') == "Completed"
                            ? R.colors.green
                            : (toDoData.status ?? '') == "Overdue"
                                ? R.colors.darkRed
                                : R.colors.orange))
              ]))
        ]));
  }
}

/*
class ToDoListItem extends StatelessWidget {
  final Data toDoData;

  final ToDoModel toDoModel;
  final int index;
  final ToDoController controller;

  const ToDoListItem({
    super.key,
    required this.toDoModel,
    required this.index,
    required this.controller,
    required this.toDoData,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.only(right: 1.5.h),
        child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
          Expanded(
              flex: 2,
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                        // text: clientData.firstName ?? 'no First Name found',

                        (toDoData.priority ?? 'asas') == R.strings.low
                            ? R.icons.orangeCircle
                            : (toDoData.priority ?? 'asas') == R.strings.medium
                                ? R.icons.greenCircle
                                : R.icons.darkRedCircle,
                        width: 3.5.w,
                        height: 2.5.h),
                    SizedBox(height: 0.5.h),
                    buildText(
                        // text: toDoModel.priority,
                        text: toDoData.priority ?? 'dsfsd',
                        style:
                            (toDoData.priorityColor ?? 'dasd') == R.strings.low
                                ? R.styles.orange_14
                                : toDoData.priorityColor == R.strings.medium
                                    ? R.styles.green_14
                                    : R.styles.darkRed_14)
                  ])),
          Expanded(
              flex: 3,
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildText(
                        text: toDoData.taskTitle ?? 'dfdf',
                        style: R.styles.black_16_600),
                    if (toDoData.description.isNotEmpty) ...[
                      SizedBox(height: 1.h),
                      buildText(
                          text: toDoData.description ?? 'ddf',
                          style: R.styles.grey_15_400)
                    ]
                  ])),
          Expanded(
              flex: 2,
              child:
                  Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                buildText(
                    text: R.strings.dueDateWithOutSign,
                    style: R.styles.grey_15_400),
                SizedBox(height: 0.75.h),
                buildText(
                    text: DateFormat('dd-MM-yyyy').format(toDoData.dueDate),
                    style: R.styles.grey_15_400),
                SizedBox(height: 0.75.h),
                buildText(
                    text: toDoData.status ?? 'dsds',
                    style: R.styles.font14_400.copyWith(
                        color: toDoData.statusColor == R.strings.completed
                            ? R.colors.green
                            : R.colors.orange))
              ]))
        ]));
  }
}
*/
/*
class ToDoListItem extends StatelessWidget {
  final Data toDoData;

  final int index;
  final ToDoController controller;

  const ToDoListItem({
    super.key,
    required this.index,
    required this.controller,
    required this.toDoData,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 1.5.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  (toDoData.priority ?? 'asas') == R.strings.low
                      ? R.icons.orangeCircle
                      : (toDoData.priority ?? 'asas') == R.strings.medium
                          ? R.icons.greenCircle
                          : R.icons.darkRedCircle,
                  width: 3.5.w,
                  height: 2.5.h,
                ),
                SizedBox(height: 0.5.h),
                buildText(
                  text: toDoData.priority ?? 'dsfsd',
                  style: (toDoData.priorityColor ?? 'dasd') == R.strings.low
                      ? R.styles.orange_14
                      : toDoData.priorityColor == R.strings.medium
                          ? R.styles.green_14
                          : R.styles.darkRed_14,
                ),
              ],
            ),
          ),
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                buildText(
                  text: toDoData.taskTitle ?? 'dfdf',
                  style: R.styles.black_16_600,
                ),
                // Corrected code for 'isNotEmpty' error
                if (toDoData.description?.isNotEmpty == true) ...[
                  SizedBox(height: 1.h),
                  buildText(
                    text: toDoData.description!,
                    style: R.styles.grey_15_400,
                  ),
                ],
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                buildText(
                  text: R.strings.dueDateWithOutSign,
                  style: R.styles.grey_15_400,
                ),
                SizedBox(height: 0.75.h),
                // Corrected code for DateFormat error
               */
/* buildText(
                  text: toDoData.dueDate != null
                      ? DateFormat('dd-MM-yyyy')
                          .format(DateTime.parse(toDoData.dueDate!))
                      : 'N/A',
                  style: R.styles.grey_15_400,
                ),*/
/*

                // Corrected code for DateFormat error
                buildText(
                  text: toDoData.dueDate != null
                      ? DateFormat('dd-MM-yyyy').format(
                      DateFormat('dd-MM-yyyy').parse(toDoData.dueDate!))
                      : 'N/A',
                  style: R.styles.grey_15_400,
                ),
                SizedBox(height: 0.75.h),
                buildText(
                  text: toDoData.status ?? 'dsds',
                  style: R.styles.font14_400.copyWith(
                    color: toDoData.statusColor == R.strings.completed
                        ? R.colors.green
                        : R.colors.orange,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
*/
