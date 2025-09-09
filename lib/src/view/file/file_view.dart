import 'package:advocate_dairy/src/view/file/file_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/*
class FileView extends GetView<FileController> {
  const FileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: R.colors.white,
        appBar: buildAppBar(),
        body: SafeArea(
            child: SingleChildScrollView(
                child: Padding(
                    padding: EdgeInsets.all(2.h),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonButton(
                              backgroundColor: R.colors.blue,
                              buttonText: R.strings.add,
                              onPressed: () {
                                controller.pickFile();
                              }),
                          SizedBox(height: 5.h),
                          Obx(() {
                            final bool isUploading = controller.isLoading.value;
                            final bool hasFileSelected =
                                controller.selectedFile.value != null;
                            final bool canUpload =
                                hasFileSelected && !isUploading;
                            return Column(children: [
                              buildText(
                                  text: controller.uploadStatus.value,
                                  style: R.styles.black_15_400),
                              SizedBox(height: 5.h),
                              CommonButton(
                                  onPressed: canUpload
                                      ? () => controller.uploadSelectedFile()
                                      : () {},
                                  backgroundColor: isUploading
                                      ? R.colors.grey
                                      : R.colors.green,
                                  buttonText: isUploading
                                      ? R.strings.uploading
                                      : R.strings.uploadingFile,
                                  icon: isUploading
                                      ? CircularProgressIndicator(
                                          color: R.colors.white, strokeWidth: 2)
                                      : Image.asset(R.icons.uploadIcon,
                                          color: R.colors.white,
                                          height: 5.h,
                                          width: 5.w))
                            ]);
                          }),
                          SizedBox(height: 2.h),
                          Obx(() {
                            final String imageUrl =
                                controller.uploadedImageUrl.value;

                            final String fileExtension =
                                imageUrl.split('.').last.toLowerCase();
                            final bool isImage =
                                ['jpg', 'png', 'jpeg'].contains(fileExtension);

                            return Container(
                              padding: EdgeInsets.all(2.h),
                              decoration: BoxDecoration(
                                  color: R.colors.lightGreyShade100,
                                  borderRadius: BorderRadius.circular(10)),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  buildText(
                                      text: R.strings.uploadedFile,
                                      style: R.styles.font16_600),
                                  SizedBox(height: 3.h),
                                  if (isImage)
                                    Image.network(
                                      imageUrl,
                                      fit: BoxFit.cover,
                                      height: 35.h,
                                      width: double.infinity,
                                    ),
                                  SizedBox(height: 3.h),
                                  Row(
                                    children: [
                                      buildText(
                                        text: R.strings.uploadedFileName,
                                        style: R.styles.font16_600,
                                      ),
                                      Expanded(
                                        child: buildText(
                                          text: imageUrl.split('/').last,
                                          // Display file name from URL
                                          style: R.styles.black_15_400,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          }),
                        ])))));
  }

  buildAppBar() {
    return PreferredSize(
        preferredSize: Size.fromHeight(6.h),
        child: CommonAppBar(
            title: R.strings.file,
            showBackButton: true,
            titleStyle: R.styles.black_16_600));
  }
}
*/

class FileView extends GetView<FileController> {
  const FileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('File Upload Demo')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Obx(() => Text(controller.uploadStatus.value)),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => controller.pickFile(),
              child: Text('Pick File'),
            ),
            SizedBox(height: 10),
            SizedBox(height: 30),
            Obx(() {
              final url = controller.uploadedImageUrl.value;
              final ext = url.split('.').last.toLowerCase();
              final isImage = ['jpg', 'jpeg', 'png'].contains(ext);

              if (url.isEmpty) return SizedBox();

              return Column(
                children: [
                  if (isImage)
                    Image.network(
                      url,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  SizedBox(height: 10),
                  Text('File URL: ${url.split('/').last}'),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }

}

/* Obx(() {
              final isUploading = controller.isLoading.value;
              final canUpload = controller.selectedFile.value != null && !isUploading;
              return ElevatedButton(
                onPressed: canUpload ? controller.uploadSelectedFile : null,
                child: isUploading
                    ? CircularProgressIndicator(color: Colors.white)
                    : Text('Upload File'),
              );
            }),*/

/*
class FileView extends GetView<FileController> {
  const FileView({super.key});

  @override
  Widget build(BuildContext context) {
    final String base64String = FileController.fullDataUri.split(',').last;
    final Uint8List decodedBytes = base64Decode(base64String);

    return Scaffold(
        backgroundColor: R.colors.white,
        appBar: buildAppBar(),
        body: SafeArea(
            child: SingleChildScrollView(
                child: Padding(
                    padding: EdgeInsets.all(2.h),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonButton(
                              backgroundColor: R.colors.blue,
                              buttonText: R.strings.add,
                              onPressed: () {
                                controller.pickFile();
                              }),
                          SizedBox(height: 5.h),
                          Obx(() {
                            final bool isUploading = controller.isLoading.value;
                            final bool hasFileSelected =
                                controller.selectedFile.value != null;
                            final bool canUpload =
                                hasFileSelected && !isUploading;
                            return Column(children: [
                              buildText(
                                  text: controller.uploadStatus.value,
                                  style: R.styles.black_15_400),
                              SizedBox(height: 5.h),
                              CommonButton(
                                  onPressed: canUpload
                                      ? () => controller.uploadSelectedFile()
                                      : () {},
                                  backgroundColor: isUploading
                                      ? R.colors.grey
                                      : R.colors.green,
                                  buttonText: isUploading
                                      ? R.strings.uploading
                                      : R.strings.uploadingFile,
                                  icon: isUploading
                                      ? CircularProgressIndicator(
                                          color: R.colors.white, strokeWidth: 2)
                                      : Image.asset(R.icons.uploadIcon,
                                          color: R.colors.white,
                                          height: 5.h,
                                          width: 5.w))
                            ]);
                          }),
                          SizedBox(height: 2.h),
                          Obx(() {
                            if (controller.uploadedFile.value == null) {
                              return SizedBox();
                            }
                            final File file = controller.uploadedFile.value!;
                            final String fileName = file.path.split('/').last;
                            final String fileExtension =
                                fileName.split('.').last.toLowerCase();
                            final bool isImage =
                                ['jpg', 'png', 'jpeg'].contains(fileExtension);
                            return Container(
                                padding: EdgeInsets.all(2.h),
                                decoration: BoxDecoration(
                                    color: R.colors.lightGreyShade100,
                                    borderRadius: BorderRadius.circular(10)),
                                child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      buildText(
                                          text: R.strings.uploadedFile,
                                          style: R.styles.font16_600),
                                      SizedBox(height: 3.h),
                                      if (isImage)
                                        Image.file(file,
                                            fit: BoxFit.cover,
                                            height: 35.h,
                                            width: double.infinity),
                                      SizedBox(height: 3.h),
                                      Row(children: [
                                        buildText(
                                            text: R.strings.uploadedFileName,
                                            style: R.styles.font16_600),
                                        Expanded(
                                            child: buildText(
                                                text: fileName,
                                                style: R.styles.black_15_400))
                                      ])
                                    ]));
                          })

                          */
/*   Center(
                              child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                SizedBox(height: 20),
                                Image.memory(decodedBytes,
                                    width: 100,
                                    height: 100,
                                    fit: BoxFit.contain)
                              ]))*/
/*


                        ])))));
  }

  buildAppBar() {
    return PreferredSize(
        preferredSize: Size.fromHeight(6.h),
        child: CommonAppBar(
            title: R.strings.file,
            showBackButton: true,
            titleStyle: R.styles.black_16_600));
  }
}
*/
/*   Obx(() {
                            if (controller.uploadedFile.value == null) {
                              return SizedBox();
                            }
                            final File file = controller.uploadedFile.value!;
                            final String fileName = file.path.split('/').last;
                            final String fileExtension =
                                fileName.split('.').last.toLowerCase();
                            final bool isImage =
                                ['jpg', 'png', 'jpeg'].contains(fileExtension);
                            return Container(
                                padding: EdgeInsets.all(2.h),
                                decoration: BoxDecoration(
                                    color: R.colors.lightGreyShade100,
                                    borderRadius: BorderRadius.circular(10)),
                                child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      buildText(
                                          text: R.strings.uploadedFile,
                                          style: R.styles.font16_600),
                                      SizedBox(height: 3.h),
                                      if (isImage)
                                        Image.file(file,
                                            fit: BoxFit.cover,
                                            height: 35.h,
                                            width: double.infinity),
                                      SizedBox(height: 3.h),
                                      Row(children: [
                                        buildText(
                                            text: R.strings.uploadedFileName,
                                            style: R.styles.font16_600),
                                        Expanded(
                                            child: buildText(
                                                text: fileName,
                                                style: R.styles.black_15_400))
                                      ])
                                    ]));
                          })*/

/*final String base64String = FileController.fullDataUri.split(',').last;
    final Uint8List decodedBytes = base64Decode(base64String);*/

/*   Center(
                              child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                SizedBox(height: 20),
                                Image.memory(decodedBytes,
                                    width: 100,
                                    height: 100,
                                    fit: BoxFit.contain)
                              ]))*/
