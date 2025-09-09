import 'package:advocate_dairy/global/widgets/all_widgets.dart';
import 'package:advocate_dairy/src/view/client/model/client_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../../global/constants/resource/resources.dart';
import '../client_controller.dart';

class ClientListItem extends GetView<ClientController> {
  final ClientData clientList;
  final int index;

  const ClientListItem(
      {super.key, required this.clientList, required this.index});

  @override
  Widget build(BuildContext context) {
    final backgroundColor = controller.getBackgroundColor(index);
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 2.h),
        child: Row(children: [
          Container(
              width: 18.w,
              height: 8.h,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  color: backgroundColor,
                  borderRadius: BorderRadius.circular(8)),
              child: buildText(
                  text: (clientList.firstName != null &&
                      clientList.firstName!.isNotEmpty)
                      ? clientList.firstName![0].toUpperCase()
                      : '?',
                  style: R.styles.black_15_600)),
          SizedBox(width: 2.3.h),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                buildText(
                    text: clientList.firstName ?? 'no First Name found',
                    style: R.styles.black_16_600),
                SizedBox(height: 0.5.h),
                buildText(
                    text: clientList.mobileNo ?? 'no Mobile No found',
                    style: R.styles.grey_15_400),
                SizedBox(height: 0.5.h),
                buildText(
                    text:
                        "${R.strings.receivable} ${R.strings.rupeesSign} 450000.55",
                    style: R.styles.grey_15_400),
                SizedBox(height: 0.5.h),
                buildText(
                    text: "${R.strings.managedBy} Abhi joshi",
                    style: R.styles.grey_15_400)
              ]))
        ]));
  }
}

// ${clientModel.receivable.toStringAsFixed(2)
