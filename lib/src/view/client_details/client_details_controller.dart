import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/networking/repository.dart';
import '../../../global/utils/logger.dart';
import '../client_details_case_tab/model/client_detail_model.dart';

class ClientDetailsController extends GetxController {
  late TabController tabController;
  var selectedTabIndex = 0.obs;
  List<String> tabs = [R.strings.caseHeading, R.strings.details];

  RxList<ClientDetailData> clientDetailsData = <ClientDetailData>[].obs;

  final isLoading = false.obs;
  late int id;

  @override
  void onInit() {
    super.onInit();

    final args = Get.arguments;

    if (args != null && args is Map && args.containsKey('id')) {
      id = args['id'];
      logPrint('ID received for Client Details: $id');
      fetchClientDetails();
    } else {
      logPrint('Error: No ID provided in Get.arguments');
      Get.snackbar('Error', 'No ID found for client details.');
    }
  }

  Future<void> fetchClientDetails() async {
    isLoading.value = true;
    try {
      final response = await AppRepository.getClientDetail(id: id);
      if (response.status == 1) {
        clientDetailsData.clear();
        if (response.data != null) {
          clientDetailsData.add(response.data!);
        }
      } else {
        Fluttertoast.showToast(
            msg: response.message ?? "Failed to load client data.");
      }
    } catch (e) {
      isLoading.value = false;
      Fluttertoast.showToast(
        msg: "An error occurred while fetching data.",
      );
    } finally {
      isLoading.value = false;
    }
  }
}
