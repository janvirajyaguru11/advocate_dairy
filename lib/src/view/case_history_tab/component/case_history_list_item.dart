import 'package:advocate_dairy/src/view/case_history_tab/case_history_tab_controller.dart';
import 'package:advocate_dairy/src/view/case_history_tab/model/case_history_model.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:timeline_tile/timeline_tile.dart';
import '../../../../global/constants/resource/resources.dart';
import '../../../../global/widgets/all_widgets.dart';

class CaseHistoryListItem extends StatelessWidget {
  final CaseHistoryModel caseHistoryModel;
  final CaseHistoryTabController controller;
  final bool isFirst;

  const CaseHistoryListItem({
    super.key,
    required this.controller,
    required this.caseHistoryModel,
    this.isFirst = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.only(left: 2.h),
        child: TimelineTile(
            axis: TimelineAxis.vertical,
            alignment: TimelineAlign.start,
            isFirst: isFirst,
            indicatorStyle: IndicatorStyle(
                width: 2.5.w,
                height: 2.5.h,
                indicator: Container(
                    decoration: BoxDecoration(
                        shape: BoxShape.circle, color: R.colors.blue)),
                padding:
                    EdgeInsets.symmetric(vertical: 0.75.h, horizontal: 1.h)),
            beforeLineStyle: LineStyle(color: R.colors.blue, thickness: 2),
            endChild: Container(
                margin: EdgeInsets.symmetric(vertical: 1.5.h, horizontal: 2.h),
                decoration: BoxDecoration(
                    color: R.colors.white,
                    borderRadius: BorderRadius.circular(8.0),
                    border: Border.all(
                        color: R.colors.lightGreyShade400, width: 1.0)),
                child: Padding(
                    padding: EdgeInsets.all(1.5.h),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                    child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                      buildText(
                                          text:
                                              caseHistoryModel.caseHistoryDate,
                                          style: R.styles.black_16_600),
                                      SizedBox(height: 1.h),
                                      buildText(
                                          text:
                                              caseHistoryModel.caseHistoryName,
                                          style: R.styles.grey_15),
                                      SizedBox(height: 1.h),
                                      buildText(
                                          text: caseHistoryModel.issue,
                                          style: R.styles.grey_15)
                                    ]))
                              ])
                        ])))));
  }
}
