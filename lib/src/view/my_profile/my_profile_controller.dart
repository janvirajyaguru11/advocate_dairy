import 'dart:io';
import 'package:advocate_dairy/src/view/my_profile/model/my_profile_details_model.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import '../../../global/constants/resource/resources.dart';
import '../../../global/networking/repository.dart';
import '../../../global/utils/logger.dart';
import '../../routes/app_pages.dart';

class MyProfileController extends GetxController {
  static MyProfileController get to => Get.find();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  RxList<MyProfileData> myProfileData = <MyProfileData>[].obs;

  final isLoading = false.obs;
  RxString profileImageUrl = ''.obs;

  Rx<File?> pickedImage = Rx<File?>(null);

  @override
  void onReady() {
    super.onReady();
    fetchMyProfileList();
  }

  TextEditingController firstName = TextEditingController(),
      middleName = TextEditingController(),
      lastName = TextEditingController(),
      email = TextEditingController(),
      mobileNo = TextEditingController();

  void loadDataFromValues(
      {required String firstNameValue,
      required String middleNameValue,
      required String lastNameValue,
      required String emailValue,
      required String mobileNoValue}) {
    firstName.text = firstNameValue;
    middleName.text = middleNameValue;
    lastName.text = lastNameValue;
    email.text = emailValue;
    mobileNo.text = mobileNoValue;
  }

  Future<void> fetchMyProfileList() async {
    isLoading.value = true;
    try {
      final response = await AppRepository.getMyProfileData(id: '2');
      isLoading.value = false;
      if (response.status == 1) {
        myProfileData.clear();
        if (response.data != null) {
          myProfileData.add(response.data!);
          loadDataFromValues(
              firstNameValue: response.data!.firstName ?? '',
              middleNameValue: response.data!.middleName ?? '',
              lastNameValue: response.data!.lastName ?? '',
              emailValue: response.data!.email ?? '',
              mobileNoValue: response.data!.mobile ?? '');
          profileImageUrl.value = response.data!.imagePath ?? '';
        } else {
          Fluttertoast.showToast(
              msg: response.message ?? "Failed to load data.");
        }
      }
    } catch (e) {
      isLoading.value = false;
      Fluttertoast.showToast(msg: "An error occurred while fetching data.");
    }
  }

  Future<void> updateProfile() async {
    final formState = formKey.currentState;
    if (formState == null || !formState.validate()) return;
    final File? newImage = pickedImage.value;
    if (newImage != null && !await newImage.exists()) {
      Fluttertoast.showToast(msg: "Selected image file not found.");
      return;
    }
    isLoading.value = true;
    try {
      final result = await AppRepository.updateMyProfile(
          id: '2',
          first_name: firstName.text.trim(),
          middle_name: middleName.text.trim(),
          last_name: lastName.text.trim(),
          mobile: mobileNo.text.trim(),
          email: email.text.trim(),
          image: newImage);
      isLoading.value = false;
      if (result.status == 1 && result.data != null) {
        Fluttertoast.showToast(
            msg: result.message ?? 'Profile updated successfully!',
            toastLength: Toast.LENGTH_LONG,
            fontSize: 16,
            backgroundColor: R.colors.blue,
            textColor: R.colors.white);
        final imageUrl = result.data?['imageUrl'];
        if (imageUrl != null) {
          logPrint(
              'Profile image updated successfully.\n Image URL: $imageUrl\n');
        }
        Get.offAllNamed(Routes.dashBoardView);
      } else {
        Fluttertoast.showToast(
            msg: result.message ?? 'Something went wrong.',
            toastLength: Toast.LENGTH_LONG,
            backgroundColor: R.colors.lightGreyShade600,
            textColor: R.colors.black);
      }
    } catch (error) {
      isLoading.value = false;
      logPrint('Update profile failed: $error');
      Fluttertoast.showToast(
          msg: 'Failed to update profile.',
          backgroundColor: R.colors.red,
          textColor: R.colors.white);
    }
  }
}

/*
@override
void onReady() {
  // fetchMyProfileList();
  MyProfileController.to.fetchMyProfileList();

}*/
