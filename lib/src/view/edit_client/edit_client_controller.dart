import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/constants/string.dart';
import '../../routes/app_pages.dart';

class EditClientController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  RxString radioButtonForMaleFemale = RxString('');
  Rx<String?> maleFemaleSelectionError = Rx<String?>(null);
  Rx<String?> singleAdvocateAndMultipleSelectionError = Rx<String?>(null);
  final maleFemaleCheckValue = false.obs;

  RxBool addMorePerson = false.obs;

  final RxList<int> singleAdvocateList = <int>[].obs;
  final RxList<int> multipleAdvocateList = <int>[].obs;

  RxList<Map<String, TextEditingController>> distributors =
      <Map<String, TextEditingController>>[].obs;

  TextEditingController firstName = TextEditingController(),
      middleName = TextEditingController(),
      lastName = TextEditingController(),
      email = TextEditingController(),
      mobileNo = TextEditingController(),
      address = TextEditingController(),
      advocateName = TextEditingController(),
      alternativeMobileNo = TextEditingController(),
      state = TextEditingController(),
      city = TextEditingController(),
      referenceName = TextEditingController(),
      referenceNo = TextEditingController();

  String appBarTitle = R.strings.editClient;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null && Get.arguments[ksArgIsEditing] == true) {
      appBarTitle = R.strings.addClient;
    }
    update();
  }

  final caseTransferValueCheck = false.obs;

  var radioButtonForSingleAdvocateAndMultiple = R.strings.singleAdvocate.obs;

  var advocateCards = <Map<String, TextEditingController>>[].obs;

  void addAdvocateCard() {
    advocateCards.add({
      R.strings.firstNameHeading: TextEditingController(),
      R.strings.middleNameHeading: TextEditingController(),
      R.strings.lastNameHeading: TextEditingController(),
      R.strings.mobileNoHeading: TextEditingController(),
      R.strings.address: TextEditingController(),
      R.strings.advocateName: TextEditingController(),
    });
  }

  void removeAdvocateCard(int index) {
    advocateCards[index].forEach((key, controller) => controller.dispose());
    advocateCards.removeAt(index);
  }

  void singleAdvocateAndMultipleSelection(String val) {
    radioButtonForSingleAdvocateAndMultiple.value = val;
    singleAdvocateAndMultipleSelectionError.value = null;
  }

  void toggledAddMorePersonCheckValue(bool? value) {
    if (value != null) {
      maleFemaleCheckValue.value = value;
    }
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

  void goToHome() {
    Get.offAllNamed(Routes.dashBoardView);
  }
}
