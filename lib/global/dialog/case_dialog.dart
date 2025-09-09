import 'package:advocate_dairy/global/widgets/all_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../src/routes/app_pages.dart';
import '../constants/resource/resources.dart';

class CaseDialog extends StatelessWidget {
  const CaseDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
            child: Center(
                child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        color: R.colors.white),
                    margin: EdgeInsets.symmetric(horizontal: 5.h),
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(2.h),
                          decoration: BoxDecoration(
                              color: R.colors.blue,
                              borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(10),
                                  topRight: Radius.circular(10))),
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                buildText(
                                    text: R.strings.abcCase,
                                    style: R.styles.white_15_400),
                                InkWell(
                                    onTap: () => Get.back(),
                                    child: Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 0.5.h, vertical: 0.5.h),
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: R.colors.white),
                                        child: Image.asset(R.icons.cancel,
                                            height: 1.h, color: R.colors.blue)))
                              ])),
                      SizedBox(height: 2.5.h),
                      Padding(
                          padding: EdgeInsets.only(bottom: 2.h),
                          child: Column(children: [
                            InkWell(
                                onTap: () {
                                  Get.back();
                                  Get.toNamed(Routes.nextDateView);
                                },
                                child: buildText(
                                    text: R.strings.nextDate,
                                    style: R.styles.grey_15_400)),
                            SizedBox(height: 2.5.h),
                            InkWell(
                                onTap: () {
                                  Get.back();
                                  Get.toNamed(Routes.caseTransferView);
                                },
                                child: buildText(
                                    text: R.strings.caseTransfer,
                                    style: R.styles.grey_15_400)),
                            SizedBox(height: 2.5.h),
                            InkWell(
                                onTap: () {
                                  Get.back();
                                  Get.toNamed(Routes.caseDetails);
                                },
                                child: buildText(
                                    text: R.strings.caseDetails,
                                    style: R.styles.grey_15_400))
                          ]))
                    ])))));
  }
}
