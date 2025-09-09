import 'package:advocate_dairy/src/view/case/case_controller.dart';
import 'package:advocate_dairy/src/view/case/model/case_model.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../../global/constants/resource/resources.dart';
import '../../../../global/widgets/all_widgets.dart';

class CaseListItem extends StatelessWidget {
  final CaseList caseList;
  final CaseController controller;

  const CaseListItem(
      {super.key, required this.controller, required this.caseList});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 2.h),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          buildText(
              text: caseList.caseCode ?? '', style: R.styles.black_16_600),
          SizedBox(height: 1.h),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            buildText(
                text: caseList.clientName ?? '', style: R.styles.black_15_500),
            buildText(
                text: caseList.firstHearingDate ?? '',
                style: (caseList.firstHearingDate ?? '') ==
                        R.strings.dataNotUpdated
                    ? R.styles.darkRed_15_600
                    : R.styles.black_15_600)
          ]),
          SizedBox(height: 1.h),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            buildText(
                text: caseList.petitionerRespondent ?? '',
                style: R.styles.grey_15),
            buildText(text: 'By : Demo User', style: R.styles.grey_15)
          ]),
          SizedBox(height: 1.h),
          buildText(text: caseList.detailNames ?? '', style: R.styles.grey_15)
        ]));
  }

}

/*
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 2.h),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          buildText(text: caseModel.caseCode ?? '', style: R.styles.black_16_600),
          SizedBox(height: 1.h),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            buildText(
                text: caseModel.clientName ?? '',
                style: R.styles.black_15_500),
            buildText(
                text: caseModel.firstHearingDate ??'',
                style: (caseModel.firstHearingDate ?? ''  == R.strings.dataNotUpdated)
                    ? R.styles.darkRed_15_600
                    : R.styles.black_15_600)
          ]),
          SizedBox(height: 1.h),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            buildText(text: caseModel.petitionerRespondent ?? '', style: R.styles.grey_15),
            buildText(text: 'By : Demo User' ,style: R.styles.grey_15)
          ]),
          SizedBox(height: 1.h),
          buildText(text: caseModel.detailNames ?? '', style: R.styles.grey_15)
        ]));
  }
*/
