import 'package:advocate_dairy/global/widgets/all_widgets.dart';
import 'package:advocate_dairy/src/view/client_details/client_details_controller.dart';
import 'package:advocate_dairy/src/view/client_details_case_tab/client_details_case_tab_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/widgets/common_app_bar.dart';
import '../../routes/app_pages.dart';
import '../client_details_details_tab/client_details_details_tab_view.dart';

class ClientDetailsView extends GetView<ClientDetailsController> {
  const ClientDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 2,
        animationDuration: Duration.zero,
        child: Scaffold(
            appBar: buildAppBar(),
            backgroundColor: R.colors.white,
            body: SafeArea(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  buildHeader(),
                  buildTabBar(),
                  Expanded(
                      child: TabBarView(
                          physics: NeverScrollableScrollPhysics(),
                          children: [
                        ClientDetailsCaseTabView(),
                        ClientDetailsDetailsTabView()
                      ]))
                ]))));
  }

  buildAppBar() {
    return PreferredSize(
        preferredSize: Size.fromHeight(6.h),
        child: CommonAppBar(
            title: R.strings.clientDetails,
            titleStyle: R.styles.black_16_600,
            showBackButton: true,
            actions: [
              IconButton(
                  padding: EdgeInsets.only(right: 2.h),
                  onPressed: () {
                    Get.toNamed(Routes.editClientView);
                  },
                  icon: Image.asset(R.icons.editIcon, height: 5.h, width: 5.w))
            ],
            backgroundColor: R.colors.white));
  }

// The corrected buildHeader() method
  Widget buildHeader() {
    return Padding(
        padding: EdgeInsets.all(2.h),
        child: Row(children: [
          Container(
            width: 18.w,
            height: 8.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: R.colors.lightSky,
              borderRadius: BorderRadius.circular(8),
            ),
            child: buildText(text: R.strings.a, style: R.styles.black_15_600),
          ),
          SizedBox(width: 4.w),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Obx(() {
                  if (controller.isLoading.value ||
                      controller.clientDetailsData.isEmpty) {
                    return Center(child: CircularProgressIndicator());
                  } else {
                    return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          buildText(
                            style: R.styles.black_16_600,
                            text:
                                controller.clientDetailsData.first.firstName ??
                                    '',
                          ),
                          SizedBox(height: 0.5.h),
                          buildText(
                            text: R.strings.clientDetailsCasePersonAddress,
                            style: R.styles.grey_14,
                          ),
                          SizedBox(height: 0.5.h),
                          buildText(
                            text: R.strings.clientDetailsCasePersonPhoneNo,
                            style: R.styles.grey_14,
                          )
                        ]);
                  }
                })
              ]))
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
            Tab(text: R.strings.caseHeading),
            Tab(text: R.strings.details)
          ]),
      Divider(height: 0.1.h, thickness: 0.8, color: R.colors.lightGreyShade400)
    ]);
  }
}
