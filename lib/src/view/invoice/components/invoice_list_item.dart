import 'package:advocate_dairy/src/view/invoice/model/invoice_model.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../../global/constants/resource/resources.dart';
import '../../../../global/widgets/all_widgets.dart';
import '../invoice_controller.dart';

class InvoiceListItem extends StatelessWidget {
  final InvoiceModel invoiceModel;
  final InvoiceController controller;

  const InvoiceListItem(
      {super.key, required this.invoiceModel, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 2.h),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            buildText(
                text: invoiceModel.invoiceName, style: R.styles.black_16_600),
            buildText(text: invoiceModel.amount, style: R.styles.black_16_600)
          ]),
          SizedBox(height: 1.h),
          buildText(text: invoiceModel.invoiceDate, style: R.styles.grey_15),
          SizedBox(height: 1.h),
          buildText(text: invoiceModel.invoiceDueDate, style: R.styles.grey_15)
        ]));
  }
}
