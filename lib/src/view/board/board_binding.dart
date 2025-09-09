import 'package:advocate_dairy/src/view/board/board_controller.dart';
import 'package:get/get.dart';

class BoardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BoardController>(() => BoardController());
  }
}
