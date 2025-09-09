import 'package:advocate_dairy/src/view/receivable/model/receivable_model.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../../global/constants/resource/resources.dart';
import '../../../../global/widgets/all_widgets.dart';
import '../receivable_controller.dart';

class ReceivableListItem extends StatelessWidget {
  final ReceivableModel receivableModel;
  final ReceivableController controller;

  const ReceivableListItem(
      {super.key, required this.receivableModel, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 2.h),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            buildText(
                text: receivableModel.receivableName,
                style: R.styles.black_16_600),
            buildText(
                text: receivableModel.amount, style: R.styles.black_16_600)
          ]),
          SizedBox(height: 1.h),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            buildText(
                text: receivableModel.receiptsDate, style: R.styles.grey_15),
            buildText(text: receivableModel.daysOverDue, style: R.styles.red_14)
          ]),
          SizedBox(height: 1.h),
          buildText(
              text: receivableModel.invoiceAmount, style: R.styles.grey_15)
        ]));
  }
}
