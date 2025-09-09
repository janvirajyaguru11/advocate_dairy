import 'package:advocate_dairy/src/view/case_transfer/case_transfer_controller.dart';
import 'package:get/get.dart';

class CaseTransferBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CaseTransferController>(() => CaseTransferController());
  }
}
