import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../routes/app_pages.dart';

class NextDateController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  DateTime today = DateTime.now();

  final nextDateCheckValue = false.obs;
  var isChecked = false.obs;

  TextEditingController selectStageOfCase = TextEditingController(),
      transferDate = TextEditingController(),
      remark = TextEditingController();

  Rx<DateTime?> transferDateFroMate = Rx<DateTime?>(null);

  void toggleNextDateCheckValue(bool? value) {
    nextDateCheckValue.value = value ?? false;
    if (nextDateCheckValue.value) {
      transferDate.clear();
      transferDateFroMate.value = null;
    }
  }

  void goToHome() {
    Get.offAllNamed(Routes.dashBoardView);
  }
}
