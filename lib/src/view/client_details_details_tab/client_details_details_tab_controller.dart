import 'package:advocate_dairy/src/view/client_details_case_tab/model/client_detail_model.dart';
import 'package:get/get.dart';

import '../../../global/networking/repository.dart';
import '../../../global/utils/logger.dart';

class ClientDetailsDetailsTabController extends GetxController {
  RxList<ClientDetailData> clientDetailsData = <ClientDetailData>[].obs;

  final isLoading = false.obs;

  late int id;

  @override
  void onInit() {
    super.onInit();
    id = Get.arguments['id'];
    logPrint('ID received for Client Details Tab: $id');
    fetchClientDetails();
  }

  Future<void> fetchClientDetails() async {
    isLoading.value = true;
    try {
      final response = await AppRepository.getClientDetail(id: id);
      isLoading.value = false;
      if (response.status == 1 && response.data != null) {
        clientDetailsData.value = [response.data!];
      } else {
        Get.snackbar('Error', response.message ?? 'Failed');
      }
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Error", "An error occurred while fetching data.");
    }
  }

/*
  Future<void> fetchClientDetails() async {
    isLoading.value = true;
    try {
      final response = await AppRepository.getClientDetail();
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
*/
}
