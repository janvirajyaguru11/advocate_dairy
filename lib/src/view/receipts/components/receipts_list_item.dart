import 'package:advocate_dairy/src/view/receipts/model/receipts_model.dart';
import 'package:advocate_dairy/src/view/receipts/receipts_controller.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../../global/constants/resource/resources.dart';
import '../../../../global/widgets/all_widgets.dart';

class ReceiptsListItem extends StatelessWidget {
  final ReceiptsModel receiptsModel;
  final ReceiptsController controller;

  const ReceiptsListItem(
      {super.key, required this.receiptsModel, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 2.h),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            buildText(
                text: receiptsModel.receiptsName, style: R.styles.black_16_600),
            buildText(text: receiptsModel.amount, style: R.styles.black_16_600)
          ]),
          SizedBox(height: 1.h),
          buildText(text: receiptsModel.receiptsDate, style: R.styles.grey_15)
        ]));
  }
}
