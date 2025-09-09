import 'package:advocate_dairy/src/view/select_status/select_status_controller.dart';
import 'package:get/get.dart';

class SelectStatusBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SelectStatusController>(() => SelectStatusController());
  }
}
