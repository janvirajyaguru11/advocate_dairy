import 'package:get/get.dart';

import 'next_date_controller.dart';

class NextDateBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NextDateController>(() => NextDateController());
  }
}
