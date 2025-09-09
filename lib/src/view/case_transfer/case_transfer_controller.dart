import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes/app_pages.dart';

class CaseTransferController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  DateTime today = DateTime.now();

  TextEditingController courtNo = TextEditingController(),
      selectJudgeType = TextEditingController(),
      judgeName = TextEditingController(),
      transferDate = TextEditingController();
  Rx<DateTime?> transferDateFroMate = Rx<DateTime?>(null);
  final caseTransferValueCheck = false.obs;

  void goToHome() {
    Get.offAllNamed(Routes.dashBoardView);
  }
}
