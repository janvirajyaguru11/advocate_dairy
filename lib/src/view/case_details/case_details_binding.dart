import 'package:advocate_dairy/src/view/case_details/case_details_controller.dart';
import 'package:get/get.dart';

class CaseDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CaseDetailsController>(() => CaseDetailsController());
  }
}
