import 'package:advocate_dairy/src/view/associate/associate_controller.dart';
import 'package:advocate_dairy/src/view/associate/model/associate_list_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../../global/constants/resource/resources.dart';
import '../../../../global/widgets/all_widgets.dart';

class AssociateListItem extends GetView<AssociateController> {
  final AssociateListModel associateListModel;
  const AssociateListItem(
      {super.key, required this.associateListModel});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 2.h),
        child: Row(children: [
          Container(
              width: 18.w,
              height: 8.h,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                      image: AssetImage(R.icons.noImageAvailable),
                      fit: BoxFit.cover))),
          SizedBox(width: 2.3.h),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                buildText(
                    text: associateListModel.name,
                    style: R.styles.black_16_600),
                SizedBox(height: 0.5.h),
                buildText(
                    text: associateListModel.email,
                    style: R.styles.grey_15_400),
                SizedBox(height: 0.5.h),
                buildText(
                    text: associateListModel.phone, style: R.styles.grey_15_400)
              ]))
        ]));
  }
}
