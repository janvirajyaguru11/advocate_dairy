import 'package:advocate_dairy/src/view/case_history_tab/case_history_tab_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import 'component/case_history_list_item.dart';

class CaseHistoryTabView extends StatelessWidget {
  CaseHistoryTabView({super.key});

  final CaseHistoryTabController controller =
      Get.put(CaseHistoryTabController());

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [buildCaseHistoryTab()]));
  }

  buildCaseHistoryTab() {
    return Obx(() {
      return ListView.builder(
          padding: EdgeInsets.symmetric(vertical: 2.h),
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: controller.caseHistoryList.length,
          itemBuilder: (context, index) {
            return CaseHistoryListItem(
                caseHistoryModel: controller.caseHistoryList[index],
                controller: controller,
                isFirst: index == 0);
          });
    });
  }
}
