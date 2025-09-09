import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/constants/string.dart';
import '../../routes/app_pages.dart';

class EditAssociateController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  Rx<DateTime?> birthDateFroMate = Rx<DateTime?>(null);

  DateTime today = DateTime.now();

  Rx<File?> profilePictureImage = Rx<File?>(null);

  RxString radioButtonForMaleFemale = RxString('');
  Rx<String?> maleFemaleSelectionError = Rx<String?>(null);

  RxString priorityType = RxString('');
  Rx<String?> priorityError = Rx<String?>(null);

  TextEditingController firstName = TextEditingController(),
      middleName = TextEditingController(),
      lastName = TextEditingController(),
      email = TextEditingController(),
      mobileNo = TextEditingController(),
      address = TextEditingController(),
      alternativeMobileNo = TextEditingController(),
      state = TextEditingController(),
      city = TextEditingController(),
      zipCode = TextEditingController(),
      dateOfBirth = TextEditingController(),
      maritalStatus = TextEditingController(),
      department = TextEditingController(),
      designation = TextEditingController();

  void goToHome() {
    Get.offAllNamed(Routes.dashBoardView);
  }

  bool validateMaleFemaleSelection() {
    if (radioButtonForMaleFemale.value.isEmpty) {
      maleFemaleSelectionError.value = R.strings.validationMsgSelectGender;
      return false;
    }
    maleFemaleSelectionError.value = null;
    return true;
  }

  void maleFemaleSelection(String val) {
    radioButtonForMaleFemale.value = val;
    maleFemaleSelectionError.value = null;
  }

  String appBarTitle = R.strings.editAssociate;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null && Get.arguments[ksArgIsEditing] == true) {
      appBarTitle = R.strings.addAssociate;
    }
    update();
  }
}
