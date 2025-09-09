import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../global/constants/resource/resources.dart';

class TransactionController extends GetxController {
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
