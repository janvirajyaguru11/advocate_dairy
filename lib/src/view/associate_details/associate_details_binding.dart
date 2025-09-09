import 'package:advocate_dairy/src/view/associate_details/associate_details_controller.dart';
import 'package:get/get.dart';

class AssociateDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AssociateDetailsController>(() => AssociateDetailsController());
  }
}
