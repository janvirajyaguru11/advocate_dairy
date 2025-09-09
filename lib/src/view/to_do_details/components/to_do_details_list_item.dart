import 'package:advocate_dairy/src/view/to_do_details/model/to_do_details_model.dart';
import 'package:advocate_dairy/src/view/to_do_details/to_do_details_controller.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../../global/constants/resource/resources.dart';
import '../../../../global/widgets/all_widgets.dart';

class ToDoDetailsListItem extends StatelessWidget {
  final ToDoDetailsData toDoDetailsData;
  final ToDoDetailsController controller;

  const ToDoDetailsListItem({
    super.key,
    required this.toDoDetailsData,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
        Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          buildText(
              text: toDoDetailsData.taskTitle ?? '',
              style: R.styles.black_16_600),
          SizedBox(height: 1.h),
          Row(children: [
            buildText(text: R.strings.createdDate, style: R.styles.black_14),
            buildText(
                text: toDoDetailsData.date ?? '', style: R.styles.black_14)
          ]),
          SizedBox(height: 1.h),
          Row(children: [
            buildText(text: R.strings.dueDateHeading, style: R.styles.black_14),
            buildText(
                text: toDoDetailsData.dueDate ?? '', style: R.styles.black_14)
          ]),
          SizedBox(height: 1.h),
          buildText(
              text: toDoDetailsData.description ?? '', style: R.styles.grey_14)
        ])),
        Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.h),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Row(children: [
                Image.asset(
                    toDoDetailsData.priority == R.strings.low
                        ? R.icons.orangeCircle
                        : toDoDetailsData.priority == R.strings.medium
                            ? R.icons.greenCircle
                            : R.icons.darkRedCircle,
                    width: 3.5.w,
                    height: 2.5.h),
                SizedBox(width: 1.5.w),
                buildText(
                    text: toDoDetailsData.priority ?? '',
                    style: toDoDetailsData.priority == R.strings.low
                        ? R.styles.orange_14
                        : toDoDetailsData.priority == R.strings.medium
                            ? R.styles.green_14
                            : R.styles.darkRed_14)
              ]),
              SizedBox(height: 1.h),
              buildText(
                  text: toDoDetailsData.status ?? '',
                  style: R.styles.font14_400.copyWith(
                      color: (toDoDetailsData.status ?? '') ==
                              R.strings.completed
                          ? R.colors.green
                          : (toDoDetailsData.status ?? '') == R.strings.overdue
                              ? R.colors.darkRed
                              : R.colors.orange))
            ]))
      ])
    ]);
  }
}
