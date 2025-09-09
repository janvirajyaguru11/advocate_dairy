import 'package:advocate_dairy/src/view/appointment/appointment_controller.dart';
import 'package:advocate_dairy/src/view/appointment/model/appointment_list_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../../global/constants/resource/resources.dart';
import '../../../../global/widgets/all_widgets.dart';

class AppointmentListItem extends GetView<AppointmentController> {
  final AppointmentList appointmentList;

  const AppointmentListItem({super.key, required this.appointmentList});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 2.h),
        child: Stack(children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              buildText(
                  text: appointmentList.clientName ?? '',
                  style: R.styles.black_16_600),
              buildText(
                text: appointmentList.appointmentStatus ?? '',
                style: (appointmentList.appointmentStatus == R.strings.pending)
                    ? R.styles.orange_14
                    : (appointmentList.appointmentStatus == R.strings.close)
                        ? R.styles.darkRed_14
                        : R.styles.black_14,
              )
            ]),
            SizedBox(height: 1.h),
            Row(children: [
              buildText(
                  text: R.strings.appointmentMobileNoHeading,
                  style: R.styles.grey_14),
              buildText(
                  text: appointmentList.mobileNo ?? '', style: R.styles.grey_14)
            ]),
            SizedBox(height: 1.h),
            Row(children: [
              buildText(
                  text: R.strings.appointmentTimeHeading,
                  style: R.styles.grey_14),
              buildText(
                  text: appointmentList.time ?? '', style: R.styles.grey_14)
            ])
          ]),
          Positioned(
              top: 5.h,
              bottom: 0,
              right: 0,
              child: InkWell(
                  onTap: () {
                    controller.makePhoneCall(appointmentList.mobileNo ?? "");
                  },
                  borderRadius: BorderRadius.circular(10.h),
                  child: Container(
                      height: 8.h,
                      width: 8.w,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: R.colors.lightGreyShade300),
                      child: Center(
                          child: SizedBox(
                              height: 3.h,
                              width: 3.w,
                              child: Image.asset(R.icons.phoneIconBorderStyle,
                                  color: R.colors.black54))))))
        ]));
  }
}
