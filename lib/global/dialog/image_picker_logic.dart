import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class ImagePickerLogic {
  static Future<File?> pickImageFromGallery() async {
    final isPermissionGranted = await requestMediaPermission();
    if (isPermissionGranted) {
      try {
        final result = await FilePicker.platform
            .pickFiles(type: FileType.image, allowMultiple: false);
        if (result != null && result.files.single.path != null) {
          return File(result.files.single.path!);
        }
      } catch (e) {
        Get.snackbar("Error", "Failed to pick image: $e",
            snackPosition: SnackPosition.BOTTOM);
      }
    }
    return null;
  }

  static Future<bool> requestMediaPermission() async {
    final plugin = DeviceInfoPlugin();
    final android = await plugin.androidInfo;

    if (android.version.sdkInt >= 33) {
      final status = await Permission.photos.request();
      if (status.isGranted) {
        return true;
      } else if (status.isPermanentlyDenied) {
        await openAppSettings();
      }
      return false;
    } else {
      final status = await Permission.storage.request();
      if (status.isGranted) {
        return true;
      } else if (status.isPermanentlyDenied) {
        await openAppSettings();
      }
      return false;
    }
  }

  static Future<File?> pickImageFromCamera() async {
    final status = await Permission.camera.request();
    if (status.isGranted) {
      try {
        final picker = ImagePicker();
        final XFile? image = await picker.pickImage(source: ImageSource.camera);
        if (image != null) {
          return File(image.path);
        }
      } catch (e) {
        Get.snackbar("Error", "Failed to take a photo: $e",
            snackPosition: SnackPosition.BOTTOM);
      }
    } else if (status.isPermanentlyDenied) {
      await openAppSettings();
    }
    return null;
  }
}

/*
class ImagePickerLogic {
  static Future<void> requestPermission() async {
    final plugin = DeviceInfoPlugin();
    final android = await plugin.androidInfo;

    final storageStatus = android.version.sdkInt < 33
        ? await Permission.storage.request()
        : PermissionStatus.granted;

    if (storageStatus == PermissionStatus.granted) {
      logPrint("granted");
    }
    if (storageStatus == PermissionStatus.denied) {
      logPrint("denied");
    }
    if (storageStatus == PermissionStatus.permanentlyDenied) {
      openAppSettings();
    }
  }

  static Future<File?> pickImageFromGallery() async {
    final status = await Permission.photos.request();
    if (status.isGranted) {
      try {
        final result = await FilePicker.platform.pickFiles(
          type: FileType.image,
          allowMultiple: false,
        );
        if (result != null && result.files.single.path != null) {
          return File(result.files.single.path!);
        }
      } catch (e) {
        Get.snackbar("Error", "Failed to pick image: $e",
            snackPosition: SnackPosition.BOTTOM);
      }
    } else if (status.isPermanentlyDenied) {
      await openAppSettings();
    }
    return null;
  }

  static Future<File?> pickImageFromCamera() async {
    final status = await Permission.camera.request();
    if (status.isGranted) {
      try {
        final picker = ImagePicker();
        final XFile? image = await picker.pickImage(source: ImageSource.camera);
        if (image != null) {
          return File(image.path);
        }
      } catch (e) {
        Get.snackbar("Error", "Failed to take a photo: $e",
            snackPosition: SnackPosition.BOTTOM);
      }
    } else if (status.isPermanentlyDenied) {
      await openAppSettings();
    }
    return null;
  }
}
*/
