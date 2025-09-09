import 'package:advocate_dairy/src/view/upgrade_plan/upgrade_plan_controller.dart';
import 'package:get/get.dart';

class UpgradePlanBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UpgradePlanController>(() => UpgradePlanController());
  }
}
