import 'package:advocate_dairy/src/view/invoice/components/invoice_list_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import '../../../global/constants/resource/resources.dart';
import '../../../global/widgets/all_widgets.dart';
import 'invoice_controller.dart';

class InvoiceView extends StatelessWidget {
  InvoiceView({super.key});

  final InvoiceController controller = Get.put(InvoiceController());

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
              itemCount: controller.invoiceList.length,
              separatorBuilder: (_, __) => buildDivider(),
              itemBuilder: (context, index) {
                return InvoiceListItem(
                    invoiceModel: controller.invoiceList[index],
                    controller: controller);
              }));
    });
  }
}
