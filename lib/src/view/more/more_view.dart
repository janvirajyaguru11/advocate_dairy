import 'dart:io';

import 'package:advocate_dairy/global/widgets/all_widgets.dart';
import 'package:advocate_dairy/src/routes/app_pages.dart';
import 'package:advocate_dairy/src/view/more/more_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/dialog/log_out_dialog.dart';
import '../my_profile/my_profile_controller.dart';
import '../my_profile/my_profile_view.dart';

class MoreView extends StatelessWidget {
  MoreView({super.key});

  final MoreController controller = Get.put(MoreController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: R.colors.white,
        body: SafeArea(
            child: SingleChildScrollView(
                padding: EdgeInsets.all(2.h),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      buildProfileIconWithName(),
                      SizedBox(height: 1.5.h),
                      buildProfileList()
                    ]))));
  }

  buildProfileList() {
    return Column(children: [
      InkWell(
          onTap: () async {
            final controller = Get.put(MyProfileController());
            if (controller.myProfileData.isNotEmpty) {
              final profile = controller.myProfileData[0];
              controller.loadDataFromValues(
                  firstNameValue: profile.firstName ?? '',
                  middleNameValue: profile.middleName ?? '',
                  lastNameValue: profile.lastName ?? '',
                  emailValue: profile.email ?? '',
                  mobileNoValue: profile.mobile ?? '');
            }
            await controller.fetchMyProfileList();
            Get.to(() => MyProfileView());
          },
          child: buildTextWithIconItem(
              text: R.strings.myProfile,
              imagePath: R.icons.myProfile,
              style: R.styles.black_14,
              color: R.colors.black)),
      InkWell(
          onTap: () {
            Get.toNamed(Routes.appointmentView);
          },
          child: buildTextWithIconItem(
              text: R.strings.appointment,
              imagePath: R.icons.appointment,
              color: R.colors.black,
              style: R.styles.black_14)),
      InkWell(
          onTap: () {
            Get.toNamed(Routes.changePasswordView);
          },
          child: buildTextWithIconItem(
              text: R.strings.changePassword,
              color: R.colors.black,
              imagePath: R.icons.changePassword,
              style: R.styles.black_14)),
      InkWell(
          onTap: () {
            final androidAppUrl =
                'https://play.google.com/store/apps/details?id=com.example.advocate_dairy';
            final iosAppUrl =
                'https://www.apple.com/in/app-store/details?id=com.example.advocate_dairy';
            final appUrl = Platform.isAndroid ? androidAppUrl : iosAppUrl;
            final message = R.strings.shareAppMessage;
            SharePlus.instance.share(ShareParams(text: '$message $appUrl'));
          },
          child: buildTextWithIconItem(
              text: R.strings.shareApp,
              color: R.colors.black,
              imagePath: R.icons.share,
              style: R.styles.black_14)),
      InkWell(
          onTap: () {
            final androidAppUrl = 'https://play.google.com/store/games';
            final iosAppUrl = 'https://www.apple.com/in/app-store/';
            final appUrl = Platform.isAndroid ? androidAppUrl : iosAppUrl;
            final message = R.strings.shareAppMessage;
            SharePlus.instance.share(ShareParams(text: '$message $appUrl'));
          },
          child: buildTextWithIconItem(
              text: R.strings.rateUs,
              imagePath: R.icons.review,
              color: R.colors.black,
              style: R.styles.black_14)),
      InkWell(
          child: buildTextWithIconItem(
              text: R.strings.settings,
              color: R.colors.black,
              imagePath: R.icons.settings,
              style: R.styles.black_14)),
      InkWell(
          onTap: () {
            Get.toNamed(Routes.associateView);
          },
          child: buildTextWithIconItem(
              text: R.strings.associate,
              color: R.colors.black,
              imagePath: R.icons.associate,
              style: R.styles.black_14)),
      InkWell(
          onTap: () {
            Get.toNamed(Routes.aboutUs);
          },
          child: buildTextWithIconItem(
              text: R.strings.aboutUs,
              color: R.colors.black,
              imagePath: R.icons.aboutUs,
              style: R.styles.black_14)),
      InkWell(
          onTap: () {
            Get.toNamed(Routes.upgradePlanView);
          },
          child: buildTextWithIconItem(
              text: R.strings.upgradePlan,
              color: R.colors.black,
              imagePath: R.icons.upgradePlan,
              style: R.styles.black_14)),
      InkWell(
          onTap: () => showLogOutDialog(Get.context!),
          child: buildTextWithIconItem(
              text: R.strings.logOut,
              color: R.colors.black,
              imagePath: R.icons.logOut,
              style: R.styles.black_14))
    ]);
  }

  buildProfileIconWithName() {
    return Obx(() {
      final user = controller.loginData.value;
      final imagePath = MyProfileController.to.profileImageUrl.value;
      return Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
        Container(
            decoration:
                BoxDecoration(shape: BoxShape.circle, color: R.colors.white),
            child: imagePath.isNotEmpty
                ? Image.network(imagePath,
                    width: 20.w, height: 20.w, fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                    return Image.asset(R.icons.userProfile,
                        width: 20.w, height: 20.w, fit: BoxFit.cover);
                  })
                : Image.asset(R.icons.userProfile,
                    width: 20.w,
                    height: 20.w,
                    fit: BoxFit.contain,
                    alignment: Alignment.center)),
        SizedBox(width: 5.w),
        Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          buildText(
              text: user?.name ?? R.strings.mnsTechnologies,
              style: R.styles.black_16_600),
          SizedBox(height: 0.5.h),
          buildText(
              style: R.styles.grey_14, text: R.strings.mnsTechnologiesEmail)
        ]))
      ]);
    });
  }

  void showLogOutDialog(BuildContext context) {
    showDialog(context: context, builder: (context) => LogOutDialog());
  }
}

/*   final controller = Get.put(MyProfileController());
            if (controller.myProfileData.isNotEmpty) {
              final profile = controller.myProfileData[0];
              controller.loadDataFromValues(
                  firstNameValue: profile.firstName ?? '',
                  middleNameValue: profile.middleName ?? '',
                  lastNameValue: profile.lastName ?? '',
                  emailValue: profile.email ?? '',
                  mobileNoValue: profile.mobile ?? '');
            }
            Get.to(() => MyProfileView());
          },*/

// '$imagePath?v=${DateTime.now().millisecondsSinceEpoch}',

/* buildText(
              style: R.styles.black_16_600, text: R.strings.mnsTechnologies),*/

/*  onTap: () => Get.to(() => MyProfileView(), arguments: {
                'firstName': R.strings.mnsTechnologies,
                'middleName': '',
                'lastName': R.strings.mnsTechnologies,
                'email': R.strings.mnsTechnologiesEmail,
                'mobileNo': '1234567890'
              }),*/
