import 'package:advocate_dairy/src/view/receivable/components/receivable_list_item.dart';
import 'package:advocate_dairy/src/view/receivable/receivable_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/widgets/all_widgets.dart';

class ReceivableView extends StatelessWidget {
  ReceivableView({super.key});

  final ReceivableController controller = Get.put(ReceivableController());

  @override
  Widget build(BuildContext context) {
    return Container(
        color: R.colors.white,
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [buildInvoiceList()]));
  }

  buildInvoiceList() {
    return Obx(() {
      return SingleChildScrollView(
          child: ListView.separated(
              padding: EdgeInsets.symmetric(vertical: 2.h),
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: controller.receivableList.length,
              separatorBuilder: (_, __) => buildDivider(),
              itemBuilder: (context, index) {
                return ReceivableListItem(
                    receivableModel: controller.receivableList[index],
                    controller: controller);
              }));
    });
  }
}
