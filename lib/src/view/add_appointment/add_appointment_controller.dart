import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/networking/repository.dart';
import '../../../global/utils/logger.dart';
import '../../routes/app_pages.dart';

class AddAppointmentController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final isLoading = false.obs;

  RxString radioButtonForNewClientExistingClient = R.strings.newClient.obs;
  DateTime today = DateTime.now();

  TextEditingController newClient = TextEditingController(),
      clientName = TextEditingController(),
      clientType = TextEditingController(),
      clientMobileNo = TextEditingController(),
      date = TextEditingController(),
      note = TextEditingController(),
      status = TextEditingController(),
      time = TextEditingController();

  Rx<DateTime?> transferDateFroMate = Rx<DateTime?>(null);

  final caseTransferValueCheck = false.obs;

  void goToHome() {
    Get.offAllNamed(Routes.dashBoardView);
  }

  void clearNewClientFields() {
    newClient.clear();
    clientName.clear();
    clientMobileNo.clear();
    date.clear();
    note.clear();
    status.clear();
    time.clear();
    transferDateFroMate.value = null;
    caseTransferValueCheck.value = false;
  }

  Future<void> addAppointment() async {
    final formState = formKey.currentState;
    if (formState == null || !formState.validate()) {
      return;
    }
    isLoading.value = true;
    await AppRepository.addAppointment(
      appointment_status_id: '1',
      client_id: '2',
      client_name: clientName.text.trim(),
      date: DateFormat('yyyy-MM-dd').format(today),
      lead_id: '-1',
      mobile_no: clientMobileNo.text.trim(),
      note: note.text.trim(),
      time: time.text.trim(),
      client_type: radioButtonForNewClientExistingClient.value,
    ).then((value) {
      isLoading.value = false;
      if (value.status == 1 && value.data != null) {
        Fluttertoast.showToast(
            msg: value.message ?? 'Add Appointment successful!',
            toastLength: Toast.LENGTH_LONG,
            fontSize: 16.sp,
            backgroundColor: R.colors.blue,
            textColor: R.colors.white);
        Get.offAllNamed(Routes.dashBoardView);
      } else {
        Fluttertoast.showToast(
            msg: value.message ?? 'Something went wrong.',
            toastLength: Toast.LENGTH_LONG,
            gravity: ToastGravity.BOTTOM,
            fontSize: 16.sp,
            backgroundColor: R.colors.lightGreyShade600,
            textColor: R.colors.black);
      }
    }).onError((error, stackTrace) {
      isLoading.value = false;
      logPrint('Login failed: $error');
    });
  }
}
