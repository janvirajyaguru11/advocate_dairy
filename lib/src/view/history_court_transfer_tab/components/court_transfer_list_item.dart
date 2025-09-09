import 'package:advocate_dairy/src/view/history_court_transfer_tab/history_court_transfer_tab_controller.dart';
import 'package:advocate_dairy/src/view/history_court_transfer_tab/model/court_transfer_model.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:timeline_tile/timeline_tile.dart';

import '../../../../global/constants/resource/resources.dart';
import '../../../../global/widgets/all_widgets.dart';

class CourtTransferListItem extends StatelessWidget {
  final CourtTransferModel courtTransferModel;
  final HistoryCourtTransferTabController controller;
  final bool isFirst;

  const CourtTransferListItem({
    super.key,
    required this.courtTransferModel,
    required this.controller,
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
                                          text: courtTransferModel
                                              .courtTransferDate,
                                          style: R.styles.black_16_600),
                                      SizedBox(height: 1.h),
                                      buildText(
                                          text: courtTransferModel
                                              .courtTransferFrom,
                                          style: R.styles.grey_15),
                                      Image.asset(R.icons.downArrowIcon,
                                          color: R.colors.lightGreyShade400,
                                          height: 5.h,
                                          width: 5.w),
                                      buildText(
                                          text: courtTransferModel
                                              .courtTransferTo,
                                          style: R.styles.grey_15)
                                    ]))
                              ])
                        ])))));
  }
}
