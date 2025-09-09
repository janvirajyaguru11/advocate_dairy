import 'package:advocate_dairy/src/routes/app_pages.dart';
import 'package:advocate_dairy/src/view/case/case_controller.dart';
import 'package:advocate_dairy/src/view/case/component/case_list_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/widgets/all_widgets.dart';
import '../../../global/widgets/common_text_form_filed.dart';

class CaseView extends StatelessWidget {
  CaseView({super.key});

  final CaseController controller = Get.put(CaseController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: R.colors.white,
        body: SafeArea(
            child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(vertical: 2.h),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [buildSearchBox(), buildListOfCase()]))),
        floatingActionButton: FloatingActionButton(
            heroTag: null,
            onPressed: () {
              Get.focusScope?.unfocus();
              Get.toNamed(Routes.addCaseView);
            },
            backgroundColor: R.colors.blue,
            child: Image.asset(R.icons.add,
                color: R.colors.white, height: 5.h, width: 5.w)));
  }

  buildSearchBox() {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 1.5.h, vertical: 0.5.h),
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
                return SizedBox();
              }
            }),
            prefix: IconButton(
                icon: Image.asset(R.icons.search,
                    color: R.colors.grey, height: 5.h, width: 5.w),
                onPressed: () {}),
            controller: controller.searchBox));
  }

  buildListOfCase() {
    return Obx(() {
      return controller.caseList.isNotEmpty
          ? ListView.separated(
              padding: EdgeInsets.only(top: 2.h, bottom: 10.h),
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: controller.caseList.length,
              separatorBuilder: (_, __) => buildDivider(),
              itemBuilder: (context, index) {
                final court = controller.caseList[index];
                return InkWell(
                    onTap: () {
                      Get.toNamed(Routes.caseDetails);
                    },
                    child:
                        CaseListItem(controller: controller, caseList: court));
              })
          : Center(
              child: buildText(
                  text: R.strings.noDataAvailable, style: R.styles.font16_600));
    });
  }

/*  buildListOfBoard() {
    return Obx(() {
      return controller.boardList.isNotEmpty
          ? ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: controller.boardList.length,
          itemBuilder: (context, index) {
            final court = controller.boardList[index];
            return BoardListItem(boardData: court);
          })
          : Center(
          child: buildText(
              text: R.strings.noDataAvailable, style: R.styles.font16_600));
    });
  }*/
}
