import 'package:advocate_dairy/global/widgets/common_button.dart';
import 'package:advocate_dairy/global/widgets/common_text_form_filed.dart';
import 'package:advocate_dairy/src/view/to_do_details/components/to_do_details_list_item.dart';
import 'package:advocate_dairy/src/view/to_do_details/to_do_details_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/dialog/add_task_dialog.dart';
import '../../../global/widgets/all_widgets.dart';
import '../../../global/widgets/common_app_bar.dart';

class ToDoDetailsView extends StatelessWidget {
  ToDoDetailsView({super.key});

  final ToDoDetailsController controller = Get.put(ToDoDetailsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: R.colors.white,
        appBar: buildAppBar(context),
        body: SafeArea(
            child: Padding(
                padding: EdgeInsets.all(2.h),
                child: Form(
                    key: controller.formKey,
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          buildListOfToDoDetails(),
                          SizedBox(height: 2.h),
                          buildCommentTextBox(),
                          SizedBox(height: 4.h),
                          buildSaveButton()
                        ])))));
  }

  buildSaveButton() {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 3.h),
        child: CommonButton(
            buttonText: R.strings.save,
            backgroundColor: R.colors.blue,
            textColor: R.colors.white,
            onPressed: () {
              if (controller.formKey.currentState != null &&
                  controller.formKey.currentState!.validate()) {
                controller.addTodoComment();
              }
            }));
  }

  buildCommentTextBox() {
    return CommonTextFormFiled(
        labelText: R.strings.comment,
        maxLines: 2,
        textInputAction: TextInputAction.done,
        controller: controller.comment,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return R.strings.validationMsgEnterComment;
          }
          return null;
        });
  }

  buildAppBar(BuildContext context) {
    return PreferredSize(
        preferredSize: Size.fromHeight(6.h),
        child: CommonAppBar(
            title: R.strings.toDoDetails,
            actions: [
              IconButton(
                  padding: EdgeInsets.only(right: 2.h),
                  onPressed: () {
                    Get.focusScope?.unfocus(); // close keyboard
                    Get.dialog(AddTaskDialog(
                        task: controller.toDoDetailsList[0],
                        dialogTitle: R.strings.editTask,
                        buttonText: R.strings.edit));
                  },
                  icon: Image.asset(R.icons.editIcon, height: 5.h, width: 5.w))
            ],
            showBackButton: true,
            titleStyle: R.styles.black_16_600));
  }

  buildListOfToDoDetails() {
    return Obx(() {
      return controller.toDoDetailsList.isNotEmpty
          ? ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: controller.toDoDetailsList.length,
              itemBuilder: (context, index) {
                final toDoDetails = controller.toDoDetailsList[index];
                return ToDoDetailsListItem(
                    toDoDetailsData: toDoDetails, controller: controller);
              })
          : Center(
              child: buildText(
                  text: R.strings.noDataAvailable, style: R.styles.font16_600));
    });
  }
}
