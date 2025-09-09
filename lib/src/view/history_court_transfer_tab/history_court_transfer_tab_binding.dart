import 'package:get/get.dart';

import 'history_court_transfer_tab_controller.dart';

class HistoryCourtTransferTabBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HistoryCourtTransferTabController>(
        () => HistoryCourtTransferTabController());
  }
}
