import 'package:advocate_dairy/src/view/associate/associate_controller.dart';
import 'package:get/get.dart';

class AssociateBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AssociateController>(() => AssociateController());
  }
}
