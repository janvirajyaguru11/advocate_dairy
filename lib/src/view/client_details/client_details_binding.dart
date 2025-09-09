import 'package:advocate_dairy/src/view/client_details/client_details_controller.dart';
import 'package:get/get.dart';

class ClientDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ClientDetailsController>(() => ClientDetailsController());
  }
}
