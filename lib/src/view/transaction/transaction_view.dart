import 'package:advocate_dairy/src/view/invoice/invoice_view.dart';
import 'package:advocate_dairy/src/view/receipts/receipts_view.dart';
import 'package:advocate_dairy/src/view/receivable/receivable_view.dart';
import 'package:advocate_dairy/src/view/transaction/transaction_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/widgets/all_widgets.dart';

class TransactionView extends StatelessWidget {
  TransactionView({super.key});

  final TransactionController controller = Get.put(TransactionController());

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(
          color: R.colors.lightGreyShade100,
          child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 1.h, vertical: 2.h),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    buildSelectableBox(0, R.strings.invoice),
                    SizedBox(width: 3.w),
                    buildSelectableBox(1, R.strings.receipts),
                    SizedBox(width: 3.w),
                    buildSelectableBox(2, R.strings.receivableHeading)
                  ]))),
      Obx(() {
        if (controller.selectedIndex.value == 0) {
          return InvoiceView();
        } else if (controller.selectedIndex.value == 1) {
          return ReceiptsView();
        } else if (controller.selectedIndex.value == 2) {
          return ReceivableView();
        } else {
          return SizedBox();
        }
      })
    ]));
  }

  buildSelectableBox(int index, String text) {
    return Expanded(
        child: InkWell(
            onTap: () => controller.selectItem(index),
            child: Obx(() => Container(
                padding: EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                    border: Border.all(color: controller.getBoxColor(index)),
                    borderRadius: BorderRadius.circular(5.0),
                    color: controller.getBoxColor(index)),
                alignment: Alignment.center,
                child: buildText(
                    text: text, style: controller.getTextStyle(index))))));
  }
}
