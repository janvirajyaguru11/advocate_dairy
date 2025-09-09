import 'package:advocate_dairy/src/view/client/client_controller.dart';
import 'package:get/get.dart';

class ClientBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ClientController>(() => ClientController());
  }
}
