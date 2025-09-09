import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import '../constants/resource/resources.dart';

class CommonAppBar extends StatelessWidget {
  final String title;
  final String? subTitle;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final Color? backgroundColor;
  final Padding? padding;
  final TextStyle? titleStyle;
  final TextStyle? subTitleStyle;
  final List<Widget>? actions;

  const CommonAppBar(
      {super.key,
      required this.title,
      this.showBackButton = false,
      this.onBackPressed,
      this.backgroundColor,
      this.titleStyle,
      this.actions,
      this.subTitle,
      this.subTitleStyle,
      this.padding});

  @override
  Widget build(BuildContext context) {
    return AppBar(
        backgroundColor: backgroundColor ?? R.colors.white,
        elevation: 2,
        shadowColor: R.colors.lightGreyShade300,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        automaticallyImplyLeading: false,
        leading: showBackButton
            ? IconButton(
                icon: Image.asset(R.icons.backArrow,
                    color: R.colors.black, height: 5.h, width: 5.w),
                onPressed: () {
                  if (onBackPressed != null) {
                    onBackPressed!();
                  } else {
                    Get.back();
                  }
                })
            : null,
        title: subTitle == null
            ? Align(
                alignment: Alignment.centerLeft,
                child: Text(title,
                    style: titleStyle,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1))
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                    Text(title,
                        style: titleStyle,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1),
                    SizedBox(height: 0.5.h),
                    Text(subTitle!,
                        style: subTitleStyle,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1)
                  ]),
        actions: actions);
  }
}
