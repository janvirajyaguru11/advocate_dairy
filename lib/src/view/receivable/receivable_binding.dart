import 'package:get/get.dart';

import 'receivable_controller.dart';

class ReceivableBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ReceivableController>(() => ReceivableController());
  }
}
