import 'package:get/get.dart';

import 'client_details_details_tab_controller.dart';

class ClientDetailsDetailsTabBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ClientDetailsDetailsTabController>(
        () => ClientDetailsDetailsTabController());
  }
}
