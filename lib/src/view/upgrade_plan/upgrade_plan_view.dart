import 'package:advocate_dairy/src/view/upgrade_plan/upgrade_plan_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import '../../../global/constants/resource/resources.dart';
import '../../../global/widgets/all_widgets.dart';
import '../../../global/widgets/common_app_bar.dart';
import '../../../global/widgets/common_button.dart';
import '../../routes/app_pages.dart';

class UpgradePlanView extends GetView<UpgradePlanController> {
  const UpgradePlanView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: R.colors.white,
        appBar: buildAppBar(),
        body: SafeArea(
            child: SingleChildScrollView(
                padding: EdgeInsets.all(2.h),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 2.h),
                      buildLogo(),
                      SizedBox(height: 2.h),
                      buildAppName(),
                      SizedBox(height: 2.h),
                      buildCommonContainer(),
                      buildRowForUnlimitedCase(),
                      buildUpgradePlanButton()
                    ]))));
  }

  buildUpgradePlanButton() {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 3.h),
        child: CommonButton(
            buttonText: R.strings.upgradePlan,
            backgroundColor: R.colors.blue,
            textColor: R.colors.white,
            onPressed: () {
              Get.toNamed(Routes.dashBoardView);
            }));
  }

  buildCommonContainer() {
    return Obx(() => Column(children: [
          buildPlanContainer(
              index: 0,
              price: R.strings.upgradePlan1000,
              duration: R.strings.payFor7Days,
              planType: R.strings.weekly),
          SizedBox(height: 2.h),
          buildPlanContainer(
              index: 1,
              price: R.strings.upgradePlan5000,
              duration: R.strings.payMonthly,
              planType: R.strings.monthly),
          SizedBox(height: 2.h),
          buildPlanContainer(
              index: 2,
              price: R.strings.upgradePlan8000,
              duration: R.strings.payFully,
              planType: R.strings.yearly)
        ]));
  }

  buildPlanContainer({
    required int index,
    required String price,
    required String duration,
    required String planType,
  }) {
    return InkWell(
        onTap: () {
          controller.setSelectedPlanIndex(index);
        },
        highlightColor: Colors.transparent,
        splashColor: Colors.transparent,
        child: Container(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                    color: controller.selectedPlanIndex.value == index
                        ? R.colors.blue
                        : R.colors.lightGreyShade400,
                    width: 1.5),
                color: R.colors.white),
            padding: EdgeInsets.only(left: 1.5.h, bottom: 1.5.h),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(mainAxisAlignment: MainAxisAlignment.end, children: [
                Checkbox(
                    value: controller.selectedPlanIndex.value == index,
                    onChanged: (bool? newValue) {
                      if (newValue == true) {
                        controller.setSelectedPlanIndex(index);
                      }
                    },
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.0)),
                    side: BorderSide(color: R.colors.lightGreyShade400),
                    activeColor: R.colors.blue,
                    checkColor: R.colors.white)
              ]),
              buildText(text: price, style: R.styles.black_16_600),
              SizedBox(height: 0.5.h),
              buildText(text: duration, style: R.styles.grey_14),
              SizedBox(height: 0.5.h),
              buildText(text: planType, style: R.styles.grey_14)
            ])));
  }

  buildRowForUnlimitedCase() {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 3.5.h, vertical: 3.h),
        child:
            buildText(text: R.strings.unlimitedCase, style: R.styles.grey_15));
  }

  buildLogo() {
    return Center(
        child: Image.asset(R.icons.premiumIcon,
            height: 10.h, width: 10.h, color: R.colors.blue));
  }

  buildAppName() {
    return Center(
        child: buildText(
            text: R.strings.joinOurPremium, style: R.styles.blue_18_600));
  }

  buildAppBar() {
    return PreferredSize(
        preferredSize: Size.fromHeight(6.h),
        child: CommonAppBar(
            title: R.strings.upgradePlan,
            showBackButton: true,
            titleStyle: R.styles.black_16_600));
  }
}
