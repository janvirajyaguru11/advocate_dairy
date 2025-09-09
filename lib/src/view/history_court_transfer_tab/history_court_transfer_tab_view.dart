import 'package:advocate_dairy/src/view/history_court_transfer_tab/history_court_transfer_tab_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import 'components/court_transfer_list_item.dart';

class HistoryCourtTransferTabView extends StatelessWidget {
  HistoryCourtTransferTabView({super.key});

  final HistoryCourtTransferTabController controller =
      Get.put(HistoryCourtTransferTabController());

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [buildCourtTransferTab()]));
  }

  buildCourtTransferTab() {
    return Obx(() {
      return ListView.builder(
          padding: EdgeInsets.symmetric(vertical: 2.h),
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: controller.courtTransferList.length,
          itemBuilder: (context, index) {
            return CourtTransferListItem(
                courtTransferModel: controller.courtTransferList[index],
                controller: controller,
                isFirst: index == 0);
          });
    });
  }
}
