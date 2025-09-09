import 'package:advocate_dairy/global/dialog/add_task_dialog.dart';
import 'package:advocate_dairy/src/view/to_do/components/to_do_list_item.dart';
import 'package:advocate_dairy/src/view/to_do/to_do_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/widgets/all_widgets.dart';
import '../../routes/app_pages.dart';

class ToDoView extends StatelessWidget {
  ToDoView({super.key});

  final ToDoController controller = Get.put(ToDoController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: R.colors.white,
        body: SafeArea(child: Obx(() {
          return controller.toDoList.isNotEmpty
              ? ListView.separated(
                  padding: EdgeInsets.only(top: 2.h, bottom: 12.h),
                  separatorBuilder: (_, __) => buildDivider(),
                  itemCount: controller.toDoList.length,
                  itemBuilder: (context, index) {
                    final toDoData = controller.toDoList[index];
                    return InkWell(
                        onTap: () {
                          Get.toNamed(Routes.toDoDetailsView,
                              arguments: {'id': toDoData.id});
                        },
                        child: ToDoListItem(
                            toDoData: toDoData,
                            index: index,
                            controller: controller));
                  })
              : Center(
                  child: buildText(
                      text: R.strings.noDataAvailable,
                      style: R.styles.font16_600));
        })),
        floatingActionButton: FloatingActionButton(
            heroTag: null,
            backgroundColor: R.colors.blue,
            onPressed: () {
              Get.focusScope?.unfocus(); //keyboard close
              Get.dialog(AddTaskDialog(
                  dialogTitle: R.strings.addTask,
                  buttonText: R.strings.add,
                  task: null));
            },
            child: Image.asset(R.icons.add,
                color: R.colors.white, height: 5.h, width: 5.w)));
  }
}

/* return ListView.separated(
              padding: EdgeInsets.only(top: 2.h, bottom: 12.h),
              separatorBuilder: (_, __) => buildDivider(),
              itemCount: controller.toDoList.value?.data?.length ?? 0,
              itemBuilder: (context, index) {
                final toDoList = controller.toDoList.value!.data![index];

                return InkWell(
                    onTap: () {
                      Get.toNamed(Routes.toDoDetailsView);
                    },
                    child: ToDoListItem(
                      toDoModel: toDoList,
                      index: index,
                      controller: controller,
                      toDoData: toDoList,
                    ));
              });*/
