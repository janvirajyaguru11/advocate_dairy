import 'package:advocate_dairy/src/view/to_do_details/model/to_do_details_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/networking/repository.dart';
import '../../../global/utils/logger.dart';
import '../../routes/app_pages.dart';

class ToDoDetailsController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  TextEditingController comment = TextEditingController();

  RxList<ToDoDetailsData> toDoDetailsList = <ToDoDetailsData>[].obs;
  final isLoading = false.obs;
  late int id;

  @override
  void onInit() {
    super.onInit();
    id = Get.arguments['id'];
    logPrint('ID received for ToDo Details: $id');
    fetchToDoDetails();
  }

  Future<void> fetchToDoDetails() async {
    isLoading.value = true;
    try {
      final response = await AppRepository.getToDoDetail(id: id);
      isLoading.value = false;
      if (response.status == 1 && response.data != null) {
        toDoDetailsList.value = [response.data!];
      } else {
        Get.snackbar('Error', response.message ?? 'Failed');
      }
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Error", "An error occurred while fetching data.");
    }
  }

  Future<void> addTodoComment() async {
    final formState = formKey.currentState;
    if (formState == null || !formState.validate()) {
      return;
    }
    logPrint('ID used for Add Comment : $id');
    isLoading.value = true;
    await AppRepository.addTodoComment(
      comment: comment.text.trim(),
      id: id.toString(),
    ).then((value) {
      isLoading.value = false;
      if (value.status == 1) {
        Fluttertoast.showToast(
            msg: value.message ?? 'Add comment',
            toastLength: Toast.LENGTH_LONG,
            fontSize: 16.sp,
            backgroundColor: R.colors.blue,
            textColor: R.colors.white);
        Get.offAllNamed(Routes.dashBoardView);
      } else {
        Fluttertoast.showToast(
            msg: value.message ?? 'Something went wrong.',
            toastLength: Toast.LENGTH_LONG,
            gravity: ToastGravity.BOTTOM,
            fontSize: 16.sp,
            backgroundColor: R.colors.lightGreyShade600,
            textColor: R.colors.black);
      }
    }).onError((error, stackTrace) {
      isLoading.value = false;
      logPrint('Add comment failed : $error');
    });
  }
}

/*
  Future<void> addTodoComment() async {
    final formState = formKey.currentState;
    if (formState == null || !formState.validate()) {
      return;
    }
    isLoading.value = true;
    await AppRepository.addTodoComment(
      comment: comment.text.trim(),
    ).then((value) {
      isLoading.value = false;
      if (value.status == 1) {
        Fluttertoast.showToast(
            msg: value.message ?? 'Add comment',
            toastLength: Toast.LENGTH_LONG,
            fontSize: 16.sp,
            backgroundColor: R.colors.blue,
            textColor: R.colors.white);
        Get.offAllNamed(Routes.dashBoardView);
      } else {
        Fluttertoast.showToast(
            msg: value.message ?? 'Something went wrong.',
            toastLength: Toast.LENGTH_LONG,
            gravity: ToastGravity.BOTTOM,
            fontSize: 16.sp,
            backgroundColor: R.colors.lightGreyShade600,
            textColor: R.colors.black);
      }
    }).onError((error, stackTrace) {
      isLoading.value = false;
      logPrint('Add comment failed: $error');
    });
  }
*/

/* Future<void> fetchToDoComment() async {
    isLoading.value = true;
    try {
      final response =
          await AppRepository.addTodoComment(comment: comment.text.trim());
      isLoading.value = false;
      if (response.status == 1 && response.data != null) {
        toDoDetailsList.value = [response.data!];
      } else {
        Get.snackbar('Error', response.message ?? 'Failed');
      }
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Error", "An error occurred while fetching data.");
    }
  }*/

/*Future<void> fetchToDoDetailsList() async {
    isLoading.value = true;
    try {
      final response = await AppRepository.getToDoDetail();
      isLoading.value = false;
      if (response.status == 1) {
        if (response.data != null) {
          toDoDetailsList.value = [response.data!];
        } else {
          Fluttertoast.showToast(
            msg: response.message ?? "Failed to load data.",
          );
        }
      }
    } catch (e) {
      isLoading.value = false;
      Fluttertoast.showToast(msg: "An error occurred while fetching data.");
    }
  }*/
