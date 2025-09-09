import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import '../constants/resource/resources.dart';
import '../widgets/all_widgets.dart';
import 'image_picker_logic.dart';

class ImagePickerDialog extends StatelessWidget {
  final Function(File)? onImagePicked;

  const ImagePickerDialog({super.key, this.onImagePicked});

  Future<void> handleGalleryPick() async {
    final image = await ImagePickerLogic.pickImageFromGallery();
    if (image != null) {
      onImagePicked?.call(image);
    }
  }

  Future<void> handleCameraPick() async {
    final image = await ImagePickerLogic.pickImageFromCamera();
    if (image != null) {
      onImagePicked?.call(image);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
            child: Center(
                child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: R.colors.white),
                    margin: EdgeInsets.symmetric(horizontal: 10.w),
                    padding: EdgeInsets.all(2.5.h),
                    child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                buildText(
                                    text: R.strings.choosePhoto,
                                    style: R.styles.black_16_600),
                                InkWell(
                                    onTap: () => Get.back(),
                                    child: Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 0.8.h, vertical: 0.5.h),
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: R.colors.blue),
                                        child: Image.asset(R.icons.cancel,
                                            height: 1.h,
                                            color: R.colors.white)))
                              ]),
                          SizedBox(height: 1.5.h),
                          Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                buildImagePickerOption(
                                    iconPath: R.icons.gallery,
                                    label: R.strings.gallery,
                                    onPressed: handleGalleryPick),
                                buildImagePickerOption(
                                    iconPath: R.icons.cameraFill,
                                    label: R.strings.camera,
                                    onPressed: handleCameraPick)
                              ])
                        ])))));
  }

  buildImagePickerOption({
    required String iconPath,
    required String label,
    required Future<void> Function() onPressed,
  }) {
    return Column(children: [
      IconButton(
          icon: Image.asset(iconPath,
              color: R.colors.grey, height: 7.5.h, width: 7.5.w),
          onPressed: () async {
            Get.back();
            await onPressed();
          }),
      SizedBox(height: 0.5.h),
      Text(label)
    ]);
  }
}
