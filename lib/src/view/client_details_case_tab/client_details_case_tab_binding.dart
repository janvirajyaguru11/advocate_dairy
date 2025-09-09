import 'package:advocate_dairy/src/view/client_details_case_tab/client_details_case_tab_controller.dart';
import 'package:get/get.dart';

class ClientDetailsCaseTabBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ClientDetailsCaseTabController>(
        () => ClientDetailsCaseTabController());
  }
}
