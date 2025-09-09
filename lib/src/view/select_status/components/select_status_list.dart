import 'package:advocate_dairy/src/view/select_status/model/select_status_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../../global/constants/resource/resources.dart';
import '../../../../global/widgets/all_widgets.dart';

class SelectStatusList extends StatelessWidget {
  final SelectStatusModel selectStatusModel;

  const SelectStatusList({
    super.key,
    required this.selectStatusModel,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 2.h),
        child: InkWell(
            onTap: () {
              Get.back(result: selectStatusModel.statusType);
            },
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  buildText(
                      text: selectStatusModel.statusType,
                      style: R.styles.black_15_400)
                ])));
  }
}
