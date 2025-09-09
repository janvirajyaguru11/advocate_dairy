import 'package:advocate_dairy/src/view/to_do/to_do_controller.dart';
import 'package:get/get.dart';

class ToDoBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ToDoController>(() => ToDoController());
  }
}
