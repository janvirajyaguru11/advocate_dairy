import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/widgets/all_widgets.dart';
import '../../../global/widgets/common_app_bar.dart';
import '../../routes/app_pages.dart';

class AssociateDetailsView extends GetView<AssociateDetailsView> {
  const AssociateDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: R.colors.white,
        appBar: buildAppBar(),
        body: SafeArea(
            child:
                Column(mainAxisAlignment: MainAxisAlignment.start, children: [
          Padding(
              padding: EdgeInsets.all(2.h),
              child: Row(children: [
                Container(
                    width: 18.w,
                    height: 8.h,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: DecorationImage(
                            image: AssetImage(R.icons.noImageAvailable),
                            fit: BoxFit.cover))),
                SizedBox(width: 2.3.h),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  buildText(
                      text: R.strings.demoUser, style: R.styles.black_16_600),
                  SizedBox(height: 0.5.h),
                  buildText(
                      text: R.strings.mnsTechnologiesEmail,
                      style: R.styles.grey_15_400),
                  SizedBox(height: 0.5.h),
                  buildText(
                      text: R.strings.clientDetailsCasePersonPhoneNo,
                      style: R.styles.grey_15_400)
                ])
              ]))
        ])));
  }
}

buildAppBar() {
  return PreferredSize(
      preferredSize: Size.fromHeight(6.h),
      child: CommonAppBar(
          title: R.strings.associateDetails,
          showBackButton: true,
          actions: [
            IconButton(
                padding: EdgeInsets.only(right: 2.h),
                onPressed: () {
                  Get.toNamed(Routes.editAssociateView);
                },
                icon: Image.asset(R.icons.editIcon, height: 5.h, width: 5.w))
          ],
          titleStyle: R.styles.black_16_600));
}
