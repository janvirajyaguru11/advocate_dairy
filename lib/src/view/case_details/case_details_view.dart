import 'package:advocate_dairy/src/view/case_details/case_details_controller.dart';
import 'package:advocate_dairy/src/view/transaction/transaction_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/constants/string.dart';
import '../../../global/widgets/all_widgets.dart';
import '../../../global/widgets/common_app_bar.dart';
import '../../routes/app_pages.dart';
import '../over_view/over_view_view.dart';

class CaseDetailsView extends GetView<CaseDetailsController> {
  const CaseDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 2,
        animationDuration: Duration.zero,
        child: Scaffold(
            appBar: buildAppBar(),
            backgroundColor: R.colors.white,
            body: SafeArea(
                child: Column(children: [
              buildHeader(),
              buildTabBar(),
              Expanded(
                  child: TabBarView(
                      physics: NeverScrollableScrollPhysics(),
                      children: [OverViewView(), TransactionView()]))
            ]))));
  }

  buildHeader() {
    return Padding(
        padding: EdgeInsets.all(2.h),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
              width: 18.w,
              height: 8.h,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  color: R.colors.lightSky,
                  borderRadius: BorderRadius.circular(8)),
              child:
                  buildText(text: R.strings.ai, style: R.styles.black_15_600)),
          SizedBox(width: 4.w),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                buildText(
                    style: R.styles.black_16_600,
                    text: R.strings.caseDetailsName),
                SizedBox(height: 0.5.h),
                buildText(
                    text: R.strings.caseDetailsNo, style: R.styles.grey_14),
                SizedBox(height: 0.5.h),
                buildText(
                    text: R.strings.caseDetailDate, style: R.styles.grey_14)
              ])),
          InkWell(
              onTap: () {
                Get.toNamed(Routes.addCaseView,
                    arguments: {ksArgIsEditing: true});
              },
              child: SizedBox(
                  width: 6.w,
                  height: 6.h,
                  child: Center(child: Image.asset(R.icons.editIcon))))
        ]));
  }

  buildTabBar() {
    return Column(children: [
      TabBar(
          labelColor: R.styles.black_15_600.color,
          unselectedLabelColor: R.styles.grey_14.color,
          labelStyle: R.styles.black_15_600,
          unselectedLabelStyle: R.styles.grey_14,
          indicatorColor: R.colors.blue,
          indicatorWeight: 3.0,
          indicatorSize: TabBarIndicatorSize.tab,
          tabs: [
            Tab(text: R.strings.overView),
            Tab(text: R.strings.transaction)
          ]),
      Divider(height: 0.1.h, thickness: 0.8, color: R.colors.lightGreyShade400)
    ]);
  }

  buildAppBar() {
    return PreferredSize(
        preferredSize: Size.fromHeight(6.h),
        child: CommonAppBar(
            title: R.strings.caseDetails,
            showBackButton: true,
            titleStyle: R.styles.black_16_600,
            actions: [
              IconButton(
                  padding: EdgeInsets.only(right: 2.h),
                  onPressed: () {
                    Get.toNamed(Routes.historyDetailView);
                  },
                  icon:
                      Image.asset(R.icons.historyIcon, height: 5.h, width: 5.w))
            ]));
  }
}
