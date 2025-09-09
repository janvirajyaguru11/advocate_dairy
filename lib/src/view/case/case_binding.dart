import 'package:get/get.dart';

import 'case_controller.dart';

class CaseBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CaseController>(() => CaseController());
  }
}
