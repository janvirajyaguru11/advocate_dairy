import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/constants/string.dart';
import '../../routes/app_pages.dart';

import 'package:intl/intl.dart';

class AddCaseController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  RxString radioButtonForCasePriority = RxString('');
  Rx<String?> casePriorityError = Rx<String?>(null);
  RxString radioButtonForClientPosition = R.strings.petitioner.obs;
  RxString clientPositionError = RxString('');
  RxList<Map<String, TextEditingController>> otherPartyList =
      <Map<String, TextEditingController>>[].obs;
  final hearingDateValue = Rx<DateTime?>(null);

  DateTime today = DateTime.now();

  var isOtherPartyVisible = false.obs;
  var hasShownFirstEntryForPetitioner = false.obs;
  var hasShownFirstEntryForRespondent = false.obs;

  Rx<DateTime?> fillDateValue = Rx<DateTime?>(null);
  Rx<DateTime?> registerDateValue = Rx<DateTime?>(null);
  Rx<DateTime?> hiringDateValue = Rx<DateTime?>(null);
  Rx<DateTime?> firDateValue = Rx<DateTime?>(null);

  String appBarTitle = R.strings.addCase;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null && Get.arguments[ksArgIsEditing] == true) {
      appBarTitle = R.strings.editCase;
    }
    update();
  }

  TextEditingController client = TextEditingController(),
      caseNo = TextEditingController(),
      caseType = TextEditingController(),
      caseSubType = TextEditingController(),
      stageOfCase = TextEditingController(),
      casePriority = TextEditingController(),
      act = TextEditingController(),
      fillingNumber = TextEditingController(),
      fillingDate = TextEditingController(),
      registrationNumber = TextEditingController(),
      registerDate = TextEditingController(),
      firstHearingDate = TextEditingController(),
      cnrNumber = TextEditingController(),
      description = TextEditingController(),
      policeStation = TextEditingController(),
      firNumber = TextEditingController(),
      firDate = TextEditingController(),
      courtType = TextEditingController(),
      courtNo = TextEditingController(),
      court = TextEditingController(),
      judgeName = TextEditingController(),
      remark = TextEditingController(),
      advocateName = TextEditingController(),
      advocateNo = TextEditingController(),
      fillDateController = TextEditingController(),
      registerDateController = TextEditingController(),
      hiringDateController = TextEditingController(),
      firDateController = TextEditingController(),
      hearingDateController = TextEditingController(),
      titleController = TextEditingController(),
      descriptionController = TextEditingController(),
      judgeType = TextEditingController();

  void setFillDate(DateTime date) {
    fillDateValue.value = date;
    fillDateController.text = DateFormat('dd-MM-yyyy').format(date);
  }

  void setRegisterDate(DateTime date) {
    registerDateValue.value = date;
    registerDateController.text = DateFormat('dd-MM-yyyy').format(date);
  }

  void setHearingDate(DateTime date) {
    hearingDateValue.value = date;
    hearingDateController.text = DateFormat('dd-MM-yyyy').format(date);
  }

  void setFirDate(DateTime date) {
    firDateValue.value = date;
    firDateController.text = DateFormat('dd-MM-yyyy').format(date);
  }

  void maleFemaleSelection(String val) {
    radioButtonForClientPosition.value = val;
  }

  void selectCasePriority(String val) {
    radioButtonForCasePriority.value = val;
    casePriorityError.value = null;
  }

  void goToHome() {
    Get.offAllNamed(Routes.dashBoardView);
  }

  void clientPositionChanged(String val) {
    radioButtonForClientPosition.value = val;

    otherPartyList.clear();
    isOtherPartyVisible.value = false;

    if (val == R.strings.petitioner) {
      hasShownFirstEntryForPetitioner.value = false;
    } else {
      hasShownFirstEntryForRespondent.value = false;
    }
  }

  void addNewOtherParty() {
    isOtherPartyVisible.value = true;
    final isPetitioner =
        radioButtonForClientPosition.value == R.strings.petitioner;
    bool hasShown = isPetitioner
        ? hasShownFirstEntryForPetitioner.value
        : hasShownFirstEntryForRespondent.value;
    if (!hasShown) {
      if (isPetitioner) {
        hasShownFirstEntryForPetitioner.value = true;
      } else {
        hasShownFirstEntryForRespondent.value = true;
      }
    } else {
      otherPartyList.add({
        R.strings.name: TextEditingController(),
        R.strings.advocateName: TextEditingController(),
      });
    }
  }

//validation msg
  bool validateCasePriority() {
    if (radioButtonForCasePriority.value.isEmpty) {
      casePriorityError.value = R.strings.validationMsgSelectCasePriority;
      return false;
    }
    casePriorityError.value = null;
    return true;
  }

  void removeOtherParty(int index) {
    otherPartyList.removeAt(index);
  }

  @override
  void onClose() {
    titleController.dispose();
    descriptionController.dispose();
    super.onClose();
  }
}
