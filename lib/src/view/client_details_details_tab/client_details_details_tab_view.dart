import 'package:advocate_dairy/src/view/client_details_details_tab/client_details_details_tab_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/widgets/all_widgets.dart';

class ClientDetailsDetailsTabView extends StatelessWidget {
  ClientDetailsDetailsTabView({super.key});

  final ClientDetailsDetailsTabController controller =
      Get.put(ClientDetailsDetailsTabController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: R.colors.white,
        body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [Expanded(child: buildDetailsTabContent())]));
  }

  buildDetailsTabContent() {
    return SingleChildScrollView(
        child: Container(
            margin: EdgeInsets.only(left: 2.h, right: 2.h, top: 3.5.h),
            decoration: BoxDecoration(
                color: R.colors.white,
                border: Border.all(color: R.colors.lightGreyShade300),
                borderRadius: BorderRadius.circular(10)),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Padding(
                  padding: EdgeInsets.only(top: 1.5.h),
                  child: buildDetailRow(R.strings.name,
                      controller.clientDetailsData.first.firstName ?? '')),
              buildDetailRow(R.strings.mobileNoHeading,
                  controller.clientDetailsData.first.mobileNo ?? ''),
              buildDetailRow(R.strings.alternativeMobileNo,
                  controller.clientDetailsData.first.alternateMobileNo ?? ''),
              buildDetailRow(R.strings.emailHeading,
                  controller.clientDetailsData.first.email ?? ''),
              buildDetailRow(R.strings.address,
                  controller.clientDetailsData.first.addressLine1 ?? '',
                  showDivider: false)
            ])));
  }

  buildDetailRow(String label, String value, {bool showDivider = true}) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(
          padding: EdgeInsets.symmetric(horizontal: 2.h, vertical: 1.h),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            buildText(text: label, style: R.styles.grey_14),
            SizedBox(height: 1.h),
            buildText(text: value, style: R.styles.black_14_600)
          ])),
      if (showDivider)
        Divider(color: R.colors.lightGreyShade300, thickness: 0.8, height: 1.h)
    ]);
  }
}
