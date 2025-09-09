import 'package:advocate_dairy/src/view/select_status/components/select_status_list.dart';
import 'package:advocate_dairy/src/view/select_status/select_status_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/widgets/all_widgets.dart';
import '../../../global/widgets/common_app_bar.dart';
import '../../../global/widgets/common_text_form_filed.dart';

class SelectStatusView extends GetView<SelectStatusController> {
  const SelectStatusView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: R.colors.white,
        appBar: buildAppBar(),
        body: SafeArea(
            child: SingleChildScrollView(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
              buildSearchBox(),
              SizedBox(height: 2.h),
              buildSelectStatusList()
            ]))));
  }

  buildSearchBox() {
    return Padding(
        padding: EdgeInsets.only(left: 1.5.h, right: 1.5.h, top: 1.5.h),
        child: CommonTextFormFiled(
            keyboardType: TextInputType.text,
            hintText: R.strings.hintSearch,
            textInputAction: TextInputAction.search,
            maxLines: 1,
            suffixIcon: Obx(() {
              if (controller.searchText.value.isNotEmpty) {
                return IconButton(
                    icon: Image.asset(R.icons.grayCancel,
                        color: R.colors.grey, height: 5.h, width: 5.w),
                    onPressed: () {
                      controller.clearSearchBox();
                    });
              } else {
                return const SizedBox();
              }
            }),
            prefix: IconButton(
                icon: Image.asset(R.icons.search,
                    color: R.colors.grey, height: 5.h, width: 5.w),
                onPressed: () {}),
            controller: controller.searchBox));
  }

  buildSelectStatusList() {
    return Obx(() {
      final list = controller.filteredStatusList();
      return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: list.length,
          separatorBuilder: (_, __) => buildDivider(),
          itemBuilder: (context, index) {
            return SelectStatusList(selectStatusModel: list[index]);
          });
    });
  }

  buildAppBar() {
    return PreferredSize(
        preferredSize: Size.fromHeight(6.h),
        child: CommonAppBar(
            title: R.strings.selectStatus,
            showBackButton: true,
            titleStyle: R.styles.black_16_600));
  }
}

/* buildSelectStatusList() {
    final SelectStatusController controller = Get.find();
    return Obx(() {
      final list = controller.filteredStatusList;
      return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: list.length,
          separatorBuilder: (_, __) => buildDivider(),
          itemBuilder: (context, index) {
            return SelectStatusList(selectStatusModel: list[index]);
          });
    });
  }*/

/*  buildSelectStatusList() {
    return Obx(() {
      return SingleChildScrollView(
          child: ListView.separated(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: controller.statusList.length,
              separatorBuilder: (_, __) => buildDivider(),
              itemBuilder: (context, index) {
                return SelectStatusList(
                    selectStatusModel: controller.statusList[index]);
              }));
    });
  }*/
