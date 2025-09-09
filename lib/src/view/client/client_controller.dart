import 'dart:ui';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import '../../../global/constants/resource/resources.dart';
import '../../../global/networking/repository.dart';
import 'model/client_model.dart';

class ClientController extends GetxController {
  static ClientController get to => Get.find();
  final isLoading = false.obs;

  RxList<ClientData> clientList = <ClientData>[].obs;

  final repeatColorList = [
    R.colors.lightSky,
    R.colors.lightOrange,
    R.colors.lightPurple,
    R.colors.lightYellow
  ];

  Rxn<ClientModel> clientModel = Rxn<ClientModel>();

  Color getBackgroundColor(int index) {
    return repeatColorList[index % repeatColorList.length];
  }

  Future<void> fetchClient() async {
    isLoading.value = true;
    try {
      final response = await AppRepository.getClient();
      if (response.status == 1) {
        clientList.clear();
        if (response.data != null) {
          clientList.addAll(response.data!);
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
