import 'package:advocate_dairy/src/view/client_details_case_tab/client_details_case_tab_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/widgets/all_widgets.dart';
import 'component/client_details_case_tab_item.dart';

class ClientDetailsCaseTabView extends StatelessWidget {
  ClientDetailsCaseTabView({super.key});

  final ClientDetailsCaseTabController controller =
      Get.put(ClientDetailsCaseTabController());

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: Container(
            color: R.colors.white,
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [buildCaseTabContent()])));
  }

  buildCaseTabContent() {
    return ListView.separated(
        padding: EdgeInsets.symmetric(vertical: 2.h),
        shrinkWrap: true,
        physics: const ClampingScrollPhysics(),
        itemCount: controller.caseList.length,
        separatorBuilder: (_, __) => buildDivider(),
        itemBuilder: (context, index) {
          return ClientDetailsCaseTabItem(
              clientDetailsCaseTabModel: controller.caseList[index]);
        });
  }
}
