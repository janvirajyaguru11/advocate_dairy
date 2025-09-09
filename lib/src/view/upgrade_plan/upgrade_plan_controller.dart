import 'package:get/get.dart';

class UpgradePlanController extends GetxController {
  final RxInt selectedPlanIndex = 0.obs;

  void setSelectedPlanIndex(int index) {
    selectedPlanIndex.value = index;
  }
}
