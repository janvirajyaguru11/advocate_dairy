import 'package:advocate_dairy/global/dialog/case_filter.dart';
import 'package:advocate_dairy/src/view/board/board_view.dart';
import 'package:advocate_dairy/src/view/case/case_view.dart';
import 'package:advocate_dairy/src/view/client/client_view.dart';
import 'package:advocate_dairy/src/view/more/more_view.dart';
import 'package:advocate_dairy/src/view/to_do/to_do_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/widgets/all_widgets.dart';
import '../../../global/widgets/common_app_bar.dart';
import 'dashboard_controller.dart';

class DashboardView extends StatelessWidget {
  DashboardView({super.key});

  final DashboardController controller = Get.find<DashboardController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: buildAppBar(context),
        backgroundColor: R.colors.white,
        body: SafeArea(
            child: Obx(() => IndexedStack(
                    index: controller.currentIndex.value,
                    children: [
                      BoardView(),
                      ClientView(),
                      CaseView(),
                      ToDoView(),
                      MoreView()
                    ]))),
        bottomNavigationBar: buildBottomNavigationBar());
  }

  buildBottomNavigationBar() {
    return Obx(() => BottomNavigationBar(
            backgroundColor: R.colors.white,
            currentIndex: controller.currentIndex.value,
            onTap: controller.onTabChange,
            selectedItemColor: R.colors.blue,
            unselectedItemColor: R.colors.black,
            type: BottomNavigationBarType.fixed,
            items: [
              BottomNavigationBarItem(
                  icon: ImageIcon(AssetImage(R.icons.board), size: 2.5.h),
                  label: R.strings.board),
              BottomNavigationBarItem(
                  icon: ImageIcon(AssetImage(R.icons.client), size: 2.5.h),
                  label: R.strings.clientHeading),
              BottomNavigationBarItem(
                  icon: ImageIcon(AssetImage(R.icons.caseIcon), size: 2.5.h),
                  label: R.strings.caseHeading),
              BottomNavigationBarItem(
                  icon: ImageIcon(AssetImage(R.icons.toDo), size: 2.5.h),
                  label: R.strings.toDo),
              BottomNavigationBarItem(
                  icon: ImageIcon(AssetImage(R.icons.more), size: 2.5.h),
                  label: R.strings.more)
            ]));
  }

  buildAppBar(BuildContext context) {
    return PreferredSize(
        preferredSize: Size.fromHeight(6.h),
        child: Obx(() {
          final int index = controller.currentIndex.value;
          if (index == 1) {
            return CommonAppBar(
                title: controller.clientName.value,
                titleStyle: R.styles.black_16_600,
                showBackButton: false,
                backgroundColor: R.colors.white);
          } else if (index == 2) {
            return CommonAppBar(
                title: controller.caseHeading.value,
                titleStyle: R.styles.black_16_600,
                showBackButton: false,
                actions: [
                  IconButton(
                      padding: EdgeInsets.only(right: 2.h),
                      onPressed: () {
                        CaseFilterBottomSheet().show(context);
                      },
                      icon: Image.asset(R.icons.calenderFilter,
                          height: 5.h, width: 5.w))
                ],
                backgroundColor: R.colors.white);
          } else if (index == 3) {
            return CommonAppBar(
                title: controller.toDo.value,
                titleStyle: R.styles.black_16_600,
                showBackButton: false,
                actions: [
                  IconButton(
                      padding: EdgeInsets.only(right: 2.h),
                      onPressed: () {
                        showDueDatePicker(context);
                      },
                      icon: Image.asset(R.icons.calenderFilter,
                          height: 5.h, width: 5.w)),
                ],
                backgroundColor: R.colors.white);
          } else if (index == 4) {
            return CommonAppBar(
                title: controller.more.value,
                titleStyle: R.styles.black_16_600,
                showBackButton: false,
                backgroundColor: R.colors.white);
          } else {
            return CommonAppBar(
                title: controller.welcome.value,
                titleStyle: R.styles.black_14_300,
                subTitle: controller.mnsTechnologies.value,
                subTitleStyle: R.styles.black_15_600);
          }
        }));
  }

  void showDueDatePicker(BuildContext context) {
    DateTime selectedDate =
        (controller.transferDateFromDate?.add(Duration(days: 1))) ??
            controller.today;
    showModalBottomSheet(
        isScrollControlled: true,
        context: context,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
        builder: (_) {
          return SafeArea(
              child: SingleChildScrollView(
                  child: Container(
                      padding: EdgeInsets.all(1.h),
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                        Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextButton(
                                  onPressed: () => Get.back(),
                                  child: buildText(
                                      text: R.strings.cancel,
                                      style: R.styles.sky_14)),
                              Expanded(
                                  child: Center(
                                      child: buildText(
                                          text: R.strings.selectDate,
                                          style: R.styles.black_14))),
                              TextButton(
                                  onPressed: () {
                                    controller.dueDateTextField.text =
                                        DateFormat("dd-MM-yyyy")
                                            .format(selectedDate);
                                    Get.back();
                                  },
                                  child: buildText(
                                      text: R.strings.done,
                                      style: R.styles.sky_14))
                            ]),
                        SizedBox(height: 0.5.h),
                        SizedBox(
                            height: 25.h,
                            child: CupertinoDatePicker(
                                mode: CupertinoDatePickerMode.date,
                                dateOrder: DatePickerDateOrder.dmy,
                                minimumDate: DateTime(1900),
                                maximumDate: DateTime(3000),
                                initialDateTime: selectedDate,
                                onDateTimeChanged: (value) {
                                  selectedDate = value;
                                }))
                      ]))));
        });
  }
}

/*
class DashboardView extends StatelessWidget {
  DashboardView({super.key});

  final DashboardController controller = Get.find<DashboardController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(context),
      backgroundColor: R.colors.white,
      body: SafeArea(
          child: Obx(() => IndexedStack(
                  index: controller.currentIndex.value,
                  children: [
                    BoardView(),
                    ClientView(),
                    CaseView(),
                    ToDoView(),
                    MoreView()
                  ]))),
      bottomNavigationBar: buildBottomNavigationBar(),
    );
  }

  buildBottomNavigationBar() {
    return Obx(() => BottomNavigationBar(
            backgroundColor: R.colors.white,
            currentIndex: controller.currentIndex.value,
            onTap: controller.updateCurrentIndex,
            selectedItemColor: R.colors.blue,
            unselectedItemColor: R.colors.black,
            type: BottomNavigationBarType.fixed,
            items: [
              BottomNavigationBarItem(
                  icon: ImageIcon(AssetImage(R.icons.board), size: 2.5.h),
                  label: R.strings.board),
              BottomNavigationBarItem(
                  icon: ImageIcon(AssetImage(R.icons.client), size: 2.5.h),
                  label: R.strings.clientHeading),
              BottomNavigationBarItem(
                  icon: ImageIcon(AssetImage(R.icons.caseIcon), size: 2.5.h),
                  label: R.strings.caseHeading),
              BottomNavigationBarItem(
                  icon: ImageIcon(AssetImage(R.icons.toDo), size: 2.5.h),
                  label: R.strings.toDo),
              BottomNavigationBarItem(
                  icon: ImageIcon(AssetImage(R.icons.more), size: 2.5.h),
                  label: R.strings.more)
            ]));
  }

  buildAppBar(BuildContext context) {
    return PreferredSize(
        preferredSize: Size.fromHeight(6.h),
        child: Obx(() {
          final int index = controller.currentIndex.value;
          if (index == 1) {
            return CommonAppBar(
                title: controller.clientName.value,
                titleStyle: R.styles.black_16_600,
                showBackButton: false,
                backgroundColor: R.colors.white);
          } else if (index == 2) {
            return CommonAppBar(
                title: controller.caseHeading.value,
                titleStyle: R.styles.black_16_600,
                showBackButton: false,
                actions: [
                  IconButton(
                      padding: EdgeInsets.only(right: 2.h),
                      onPressed: () {
                        CaseFilterBottomSheet().show(context);
                      },
                      icon: Image.asset(R.icons.calenderFilter,
                          height: 5.h, width: 5.w))
                ],
                backgroundColor: R.colors.white);
          } else if (index == 3) {
            return CommonAppBar(
                title: controller.toDo.value,
                titleStyle: R.styles.black_16_600,
                showBackButton: false,
                actions: [
                  IconButton(
                      padding: EdgeInsets.only(right: 2.h),
                      onPressed: () {
                        showDueDatePicker(context);
                      },
                      icon: Image.asset(R.icons.calenderFilter,
                          height: 5.h, width: 5.w)),
                ],
                backgroundColor: R.colors.white);
          } else if (index == 4) {
            return CommonAppBar(
                title: controller.more.value,
                titleStyle: R.styles.black_16_600,
                showBackButton: false,
                backgroundColor: R.colors.white);
          } else {
            return CommonAppBar(
                title: controller.welcome.value,
                titleStyle: R.styles.black_14_300,
                subTitle: controller.mnsTechnologies.value,
                subTitleStyle: R.styles.black_15_600);
          }
        }));
  }

  void showDueDatePicker(BuildContext context) {
    DateTime selectedDate =
        (controller.transferDateFromDate?.add(Duration(days: 1))) ??
            controller.today;
    showModalBottomSheet(
        isScrollControlled: true,
        context: context,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
        builder: (_) {
          return SafeArea(
              child: SingleChildScrollView(
                  child: Container(
                      padding: EdgeInsets.all(1.h),
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                        Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextButton(
                                  onPressed: () => Get.back(),
                                  child: buildText(
                                      text: R.strings.cancel,
                                      style: R.styles.sky_14)),
                              Expanded(
                                  child: Center(
                                      child: buildText(
                                          text: R.strings.selectDate,
                                          style: R.styles.black_14))),
                              TextButton(
                                  onPressed: () {
                                    controller.dueDateTextField.text =
                                        DateFormat("dd-MM-yyyy")
                                            .format(selectedDate);
                                    Get.back();
                                  },
                                  child: buildText(
                                      text: R.strings.done,
                                      style: R.styles.sky_14))
                            ]),
                        SizedBox(height: 0.5.h),
                        SizedBox(
                            height: 25.h,
                            child: CupertinoDatePicker(
                                mode: CupertinoDatePickerMode.date,
                                dateOrder: DatePickerDateOrder.dmy,
                                minimumDate: DateTime(1900),
                                maximumDate: DateTime(3000),
                                initialDateTime: selectedDate,
                                onDateTimeChanged: (value) {
                                  selectedDate = value;
                                }))
                      ]))));
        });
  }
}
*/
