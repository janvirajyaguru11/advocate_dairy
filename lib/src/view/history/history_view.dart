import 'package:advocate_dairy/src/view/case_history_tab/case_history_tab_view.dart';
import 'package:advocate_dairy/src/view/history/history_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/widgets/common_app_bar.dart';
import '../history_court_transfer_tab/history_court_transfer_tab_view.dart';

class HistoryView extends GetView<HistoryController> {
  const HistoryView({super.key});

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
              buildTabBar(),
              Expanded(
                  child: TabBarView(
                      physics: NeverScrollableScrollPhysics(),
                      children: [
                    CaseHistoryTabView(),
                    HistoryCourtTransferTabView()
                  ]))
            ]))));
  }

  buildAppBar() {
    return PreferredSize(
        preferredSize: Size.fromHeight(6.h),
        child: CommonAppBar(
            title: R.strings.history,
            showBackButton: true,
            titleStyle: R.styles.black_16_600));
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
            Tab(text: R.strings.caseHistory),
            Tab(text: R.strings.courtTransfer)
          ]),
      Divider(height: 0.1.h, thickness: 0.8, color: R.colors.lightGreyShade400)
    ]);
  }
}
