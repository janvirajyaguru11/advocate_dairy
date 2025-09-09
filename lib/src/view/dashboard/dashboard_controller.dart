import 'package:advocate_dairy/src/view/board/board_controller.dart';
import 'package:advocate_dairy/src/view/case/case_controller.dart';
import 'package:advocate_dairy/src/view/client/client_controller.dart';
import 'package:advocate_dairy/src/view/my_profile/my_profile_controller.dart';
import 'package:advocate_dairy/src/view/to_do/to_do_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../global/constants/resource/resources.dart';

class DashboardController extends GetxController {
  bool get showBack => currentIndex.value != 0;
  DateTime? transferDateFromDate;
  DateTime today = DateTime.now();
  TextEditingController dueDateTextField = TextEditingController();
  RxString welcome = R.strings.welcome.obs;
  RxString mnsTechnologies = R.strings.mnsTechnologies.obs;
  RxString clientName = R.strings.clientHeading.obs;
  RxString more = R.strings.more.obs;
  RxString caseHeading = R.strings.caseHeading.obs;
  RxString toDo = R.strings.toDo.obs;

  final isLoading = false.obs;

  var currentIndex = 0.obs;

  void updateCurrentIndex(int index) {
    currentIndex.value = index;
  }

  void onTabChange(int index) {
    updateCurrentIndex(index);
    switch (index) {
      case 0:
        BoardController.to.fetchDashboardData();
        break;
      case 1:
        ClientController.to.fetchClient();
        break;
      case 2:
        CaseController.to.fetchCaseList();
        break;
      case 3:
        ToDoController.to.fetchToDoList();
        break;
      case 4:
        MyProfileController.to.fetchMyProfileList();
        break;
    }
  }
}
