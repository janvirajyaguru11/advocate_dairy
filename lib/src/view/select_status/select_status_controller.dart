import 'package:advocate_dairy/src/view/select_status/model/select_status_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SelectStatusController extends GetxController {
  TextEditingController searchBox = TextEditingController();
  RxString searchText = ''.obs;

  RxList<SelectStatusModel> statusList = [
    SelectStatusModel(statusType: 'close'),
    SelectStatusModel(statusType: 'complete'),
    SelectStatusModel(statusType: 'pending')
  ].obs;

  @override
  void onInit() {
    super.onInit();
    searchBox.addListener(onSearchBoxChanged);
  }

  void onSearchBoxChanged() {
    searchText.value = searchBox.text;
  }

  void clearSearchBox() {
    searchBox.clear();
  }

  List<SelectStatusModel> filteredStatusList() {
    if (searchText.value.isEmpty) {
      return statusList;
    } else {
      return statusList.where((value) {
        return value.statusType
            .toLowerCase()
            .contains(searchText.value.toLowerCase());
      }).toList();
    }
  }
}

/*
  RxList<SelectStatusModel> get filteredStatusList {
    if (searchText.value.isEmpty) {
      return statusList;
    } else {
      return statusList
          .where((status) {
            return status.statusType
                .toLowerCase()
                .contains(searchText.value.toLowerCase());
          })
          .toList()
          .obs;
    }
  }*/
