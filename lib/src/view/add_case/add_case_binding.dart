import 'package:get/get.dart';

import 'add_case_controller.dart';

class AddCaseBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddCaseController>(() => AddCaseController());
  }
}