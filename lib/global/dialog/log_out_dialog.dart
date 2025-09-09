import 'dart:io';

import 'package:advocate_dairy/global/widgets/all_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../constants/resource/resources.dart';
import '../widgets/common_button.dart';

class LogOutDialog extends StatelessWidget {
  const LogOutDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
            child: Center(
                child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: R.colors.white),
                    margin: EdgeInsets.symmetric(horizontal: 5.h),
                     padding: EdgeInsets.all(2.5.h),
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      buildText(
                          text: R.strings.logOutMsg, style: R.styles.black_16),
                      SizedBox(height: 3.5.h),
                      Row(children: [
                        Expanded(
                            child: CommonButton(
                                backgroundColor: R.colors.white,
                                borderColor: R.colors.blue,
                                textColor: R.colors.blue,
                                buttonText: R.strings.cancel,
                                onPressed: () => Get.back())),
                        SizedBox(width: 3.5.w),
                        Expanded(
                            child: CommonButton(
                                buttonText: R.strings.yes,
                                onPressed: () {
                                  exit(0);
                                },
                                backgroundColor: R.colors.blue,
                                textColor: R.colors.white))
                      ])
                    ])))));
  }
}
