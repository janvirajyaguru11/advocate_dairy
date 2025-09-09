import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

import '../../../global/networking/repository.dart';
import 'model/to_do_model.dart';

class ToDoController extends GetxController {
  static ToDoController get to => Get.find();
  final isLoading = false.obs;
  Rxn<DateTime> selectedDay = Rxn<DateTime>(DateTime.now());

  RxList<ToDoList> toDoList = <ToDoList>[].obs;

/*  @override
  void onInit() {
    super.onInit();
    fetchToDoList();
  }*/

  void fetchToDoList() async {
    isLoading.value = true;
    try {
      final response = await AppRepository.getToDOList();
      isLoading.value = false;
      if (response.status == 1) {
        toDoList.clear();
        if (response.data != null) {
          toDoList.addAll(response.data!);
        }
      } else {
        Fluttertoast.showToast(
            msg: response.message ?? "Failed to load Client data.");
      }
    } catch (e) {
      isLoading.value = false;
      Fluttertoast.showToast(
        msg: "An error occurred while fetching data.",
      );
    }

  }
}
