import 'package:get/get.dart';

import 'receipts_controller.dart';

class ReceiptsBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ReceiptsController>(() => ReceiptsController());
  }
}
