import 'package:advocate_dairy/global/widgets/all_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/widgets/common_app_bar.dart';
import 'about_us_controller.dart';

class AboutUsView extends GetView<AboutUsController> {
  const AboutUsView({super.key});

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
                      buildAppDescription(),
                      buildDivider(),
                      buildContactUs()
                    ]))));
  }

  buildLogo() {
    return Center(
        child: Image.asset(R.icons.logoBlue, height: 20.h, width: 20.h));
  }

  buildAppName() {
    return Center(
        child: buildText(text: R.strings.appName, style: R.styles.blue_18_600));
  }

  buildAppDescription() {
    return Text(
        textAlign: TextAlign.justify,
        R.strings.aboutUsDescription,
        style: R.styles.black_14);
  }

  buildContactUs() {
    return Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
      buildText(text: R.strings.contactUs, style: R.styles.black_15_600),
      SizedBox(height: 2.5.h),
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        buildTextWithIconItem(
            text: R.strings.mnsTechnologiesEmail,
            imagePath: R.icons.emailIcon,
            style: R.styles.black_14,
            color: R.colors.blue),
        buildTextWithIconItem(
            text: R.strings.aboutUsPhoneNo,
            imagePath: R.icons.phoneIcon,
            style: R.styles.black_14,
            color: R.colors.blue),
        SizedBox(height: 1.h),
        buildTextWithIconItem(
            text: R.strings.aboutUsLocation,
            imagePath: R.icons.locationIcon,
            style: R.styles.black_14,
            color: R.colors.blue)
      ])
    ]);
  }

  buildAppBar() {
    return PreferredSize(
        preferredSize: Size.fromHeight(6.h),
        child: CommonAppBar(
            title: R.strings.aboutUs,
            showBackButton: true,
            titleStyle: R.styles.black_16_600));
  }
}
