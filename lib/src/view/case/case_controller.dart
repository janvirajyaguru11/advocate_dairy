import 'package:advocate_dairy/src/view/case/model/case_model.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../global/networking/repository.dart';

class CaseController extends GetxController {
  static CaseController get to => Get.find();
  TextEditingController searchBox = TextEditingController();
  Rxn<DateTime> selectedDay = Rxn<DateTime>(DateTime.now());
  RxString searchText = ''.obs;
  final isLoading = false.obs;

  void onSearchBoxChanged() {
    searchText.value = searchBox.text;
  }

  void clearSearchBox() {
    searchBox.clear();
  }

  void resetAndFetch() {
    selectedDay.value = DateTime.now();
    fetchCaseList();
  }

  @override
  void onClose() {
    searchBox.removeListener(onSearchBoxChanged);
    super.onClose();
    resetAndFetch();
  }

  @override
  void onInit() {
    super.onInit();
    selectedDay.value = DateTime.now();
    searchBox.addListener(onSearchBoxChanged);
    // fetchCaseList();
  }

  RxList<CaseList> caseList = <CaseList>[].obs;

  void fetchCaseList() async {
    isLoading.value = true;
    final String selectedDate =
        DateFormat('yyyy-MM-dd').format(selectedDay.value ?? DateTime.now());
    try {
      final response = await AppRepository.getCaseList(date: selectedDate);
      isLoading.value = false;
      if (response.status == 1) {
        caseList.clear();
        if (response.data != null) {
          caseList.addAll(response.data!);
        } else {
          Fluttertoast.showToast(
              msg: response.message ?? "Failed to load Client data.");
        }
      }
    } catch (e) {
      isLoading.value = false;
      Fluttertoast.showToast(
        msg: "An error occurred while fetching data.",
      );
    }
  }
}
