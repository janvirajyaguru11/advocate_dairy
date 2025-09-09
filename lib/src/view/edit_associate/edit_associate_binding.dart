import 'package:advocate_dairy/src/view/edit_associate/edit_associate_controller.dart';
import 'package:get/get.dart';

class EditAssociateBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EditAssociateController>(() => EditAssociateController());
  }
}
