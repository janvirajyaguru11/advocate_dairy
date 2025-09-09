import 'package:advocate_dairy/src/view/over_view/over_view_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/widgets/all_widgets.dart';

class OverViewView extends GetView<OverViewController> {
  const OverViewView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: Padding(
            padding: EdgeInsets.symmetric(vertical: 1.5.h, horizontal: 2.h),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [buildOverviewTab()])));
  }

  buildOverviewTab() {
    return Column(children: [
      buildSection(title: R.strings.basicDetails, items: [
        buildSingleItem(R.strings.caseType, R.strings.criminalCase),
        buildRowItem(R.strings.fillingNumber, R.strings.number2266,
            R.strings.fillingDate, R.strings.dateText),
        buildRowItem(R.strings.registrationNumber, R.strings.number2266,
            R.strings.registerDate, R.strings.dateText),
        buildSingleItem(R.strings.cnrNumber, R.strings.number2266)
      ]),
      buildSection(title: R.strings.stageOfCase, items: [
        buildRowItem(R.strings.firstHearingDate, R.strings.dateText,
            R.strings.nextHearingDate, R.strings.dateText),
        buildSingleItem(R.strings.stageOfCase, R.strings.active),
        buildSingleItem(
            R.strings.courtNoAndJudge, R.strings.courtNoAndJudgeDetails)
      ]),
      buildSection(title: R.strings.respondentAndAdvocate, items: [
        buildRowItem(R.strings.sumitra, R.strings.advocate, R.strings.empty,
            R.strings.empty)
      ])
    ]);
  }

  buildSingleItem(String label, String value) {
    return Padding(
        padding: EdgeInsets.only(left: 1.5.h, bottom: 1.5.h, right: 1.5.h),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          buildText(text: label, style: R.styles.black_14_600),
          SizedBox(height: 0.5.h),
          buildText(text: value, style: R.styles.grey_14)
        ]));
  }

  buildSection({required String title, required List<Widget> items}) {
    return Container(
        margin: EdgeInsets.only(bottom: 2.5.h),
        decoration: BoxDecoration(
            border: Border(
                left: BorderSide(color: R.colors.blue, width: 1.w),
                bottom: BorderSide(
                    color: R.colors.lightGreyShade400, width: 0.2.w))),
        child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 1.5.h),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              buildText(text: title, style: R.styles.black_16_600),
              SizedBox(height: 1.5.h),
              ...items
            ])));
  }

  buildRowItem(String leftLabel, String leftValue, String rightLabel,
      String rightValue) {
    return Padding(
        padding: EdgeInsets.only(left: 1.5.h),
        child:
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Expanded(
              child: Padding(
                  padding: EdgeInsets.only(bottom: 1.5.h),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        buildText(
                            text: leftLabel, style: R.styles.black_14_600),
                        SizedBox(height: 0.5.h),
                        buildText(text: leftValue, style: R.styles.grey_14)
                      ]))),
          Expanded(
              child: Padding(
                  padding: EdgeInsets.only(bottom: 1.5.h),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        buildText(
                            text: rightLabel, style: R.styles.black_14_600),
                        SizedBox(height: 0.5.h),
                        buildText(text: rightValue, style: R.styles.grey_14)
                      ])))
        ]));
  }
}
