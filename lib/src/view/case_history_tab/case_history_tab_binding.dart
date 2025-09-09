import 'package:get/get.dart';

import 'case_history_tab_controller.dart';

class CaseHistoryTabBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CaseHistoryTabController>(() => CaseHistoryTabController());
  }
}
