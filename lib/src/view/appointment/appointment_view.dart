import 'package:advocate_dairy/src/view/appointment/component/appointment_list_item.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/widgets/all_widgets.dart';
import '../../../global/widgets/common_app_bar.dart';
import '../../routes/app_pages.dart';
import 'appointment_controller.dart';

class AppointmentView extends GetView<AppointmentController> {
  const AppointmentView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: R.colors.white,
        appBar: buildAppBar(context),
        body: SafeArea(
            child: SingleChildScrollView(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [buildTodayDate(), buildAppointmentList()]))),
        floatingActionButton: FloatingActionButton(
            heroTag: null,
            onPressed: () {
              Get.focusScope?.unfocus();
              Get.toNamed(Routes.addAppointmentView);
            },
            backgroundColor: R.colors.blue,
            child: Image.asset(R.icons.add,
                color: R.colors.white, height: 5.h, width: 5.w)));
  }

  buildAppointmentList() {
    return Obx(() {
      return controller.appointmentList.isNotEmpty
          ? SingleChildScrollView(
              child: ListView.separated(
                  padding: EdgeInsets.only(top: 2.h, bottom: 10.h),
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: controller.appointmentList.length,
                  separatorBuilder: (_, __) => buildDivider(),
                  itemBuilder: (context, index) {
                    final appointment = controller.appointmentList[index];
                    return AppointmentListItem(appointmentList: appointment);
                  }))
          : Center(
              child: buildText(
                  text: R.strings.noDataAvailable, style: R.styles.font16_600));
    });
  }

  buildTodayDate() {
    return Padding(
        padding: EdgeInsets.only(left: 2.h, top: 1.5.h),
        child: Obx(() => buildText(
            text: controller.displayDate, style: R.styles.black_15_400)));
  }

  buildAppBar(BuildContext context) {
    return PreferredSize(
        preferredSize: Size.fromHeight(6.h),
        child: CommonAppBar(
            title: R.strings.appointment,
            showBackButton: true,
            titleStyle: R.styles.black_16_600,
            actions: [
              IconButton(
                  padding: EdgeInsets.only(right: 2.h),
                  onPressed: () {
                    showDueDatePicker(context);
                  },
                  icon: Image.asset(R.icons.calenderFilter,
                      height: 5.h, width: 5.w))
            ]));
  }

  void showDueDatePicker(BuildContext context) {
    showModalBottomSheet(
        isScrollControlled: true,
        context: context,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
        builder: (_) {
          return Obx(() {
            DateTime tempSelectedDate = controller.selectedDate.value;
            return SafeArea(
                child: SingleChildScrollView(
                    child: Container(
                        padding: EdgeInsets.all(1.h),
                        child:
                            Column(mainAxisSize: MainAxisSize.min, children: [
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
                                      controller
                                          .updateAndNavigate(tempSelectedDate);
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
                                  initialDateTime: tempSelectedDate,
                                  onDateTimeChanged: (value) {
                                    tempSelectedDate = value;
                                  }))
                        ]))));
          });
        });
  }
}
