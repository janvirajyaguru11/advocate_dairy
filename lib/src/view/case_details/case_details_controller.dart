import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../global/constants/resource/resources.dart';

class CaseDetailsController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  RxMap<String, List<Map<String, String>>> overviewList = {
    'Basic Details': [
      {'Case Type': 'Criminal Cases'},
      {'Filling Number': '2266', 'Filling Date': '01-08-2025'},
      {'Registration Number': '2266', 'Registration Date': '29-07-2025'},
      {'CNR Number': '667'},
    ],
    'Stage of Case': [
      {'First Hearing Date': '04-08-2025', 'Next Hearing Date': '04-08-2025'},
      {'Stage of Case': 'Active'},
      {'Court No and Judge': '444 PRINCIPAL SENIOR CIVIL JUDGE'},
    ],
    'Respondent & Advocate': [
      {'Sumitra': 'Advocate : Virendra'},
    ],
  }.obs;

  var selectedIndex = (-1).obs;
  final selectedTabIndex = (-1).obs;

  void selectItem(int index) {
    selectedIndex.value = index;
    selectedTabIndex.value = index;
  }

  Color getBoxColor(int index) {
    return selectedIndex.value == index ? R.colors.skyBlue : R.colors.white;
  }

  TextStyle getTextStyle(int index) {
    return selectedIndex.value == index
        ? R.styles.white_15_400
        : R.styles.black_15_400;
  }
}
