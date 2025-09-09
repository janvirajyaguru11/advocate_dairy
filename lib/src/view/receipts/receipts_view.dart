import 'package:advocate_dairy/src/view/receipts/components/receipts_list_item.dart';
import 'package:advocate_dairy/src/view/receipts/receipts_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/widgets/all_widgets.dart';

class ReceiptsView extends StatelessWidget {
  ReceiptsView({super.key});

  final ReceiptsController controller = Get.put(ReceiptsController());

  @override
  Widget build(BuildContext context) {
    return Container(
        color: R.colors.white,
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [buildReceiptsList()]));
  }

  buildReceiptsList() {
    return Obx(() {
      return SingleChildScrollView(
          child: ListView.separated(
              padding: EdgeInsets.symmetric(vertical: 2.h),
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: controller.receiptsList.length,
              separatorBuilder: (_, __) => buildDivider(),
              itemBuilder: (context, index) {
                return ReceiptsListItem(
                    receiptsModel: controller.receiptsList[index],
                    controller: controller);
              }));
    });
  }
}
