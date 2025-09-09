import 'package:advocate_dairy/global/widgets/common_app_bar.dart';
import 'package:advocate_dairy/src/view/associate/associate_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/constants/string.dart';
import '../../../global/widgets/all_widgets.dart';
import '../../routes/app_pages.dart';
import 'componetns/associate_list_item.dart';

class AssociateView extends GetView<AssociateController> {
  const AssociateView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: R.colors.white,
        appBar: buildAppBar(),
        body: SafeArea(
            child: Obx(() => ListView.separated(
                padding: EdgeInsets.symmetric(vertical: 2.h),
                separatorBuilder: (_, __) => buildDivider(),
                itemCount: controller.associate.length,
                itemBuilder: (context, index) {
                  final associate = controller.associate[index];
                  return InkWell(
                      onTap: () {
                        Get.toNamed(Routes.associateDetailsView);
                      },
                      child: AssociateListItem(associateListModel: associate));
                }))),
        floatingActionButton: FloatingActionButton(
            onPressed: () {
              Get.focusScope?.unfocus();
              Get.toNamed(Routes.editAssociateView,
                  arguments: {ksArgIsEditing: true}); // Changed argument
            },
            backgroundColor: R.colors.blue,
            child: Image.asset(
                color: R.colors.white, R.icons.add, height: 5.h, width: 5.w)));
  }
}

buildAppBar() {
  return PreferredSize(
      preferredSize: Size.fromHeight(6.h),
      child: CommonAppBar(
          title: R.strings.userDetails,
          showBackButton: true,
          titleStyle: R.styles.black_16_600));
}
