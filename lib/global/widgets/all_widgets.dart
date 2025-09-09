import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../constants/resource/resources.dart';

buildDivider() {
  return Padding(
      padding: EdgeInsets.symmetric(vertical: 1.5.h),
      child: Divider(color: R.colors.lightGreyShade300, thickness: 0.8));
}

buildText({required String text, required TextStyle style}) {
  return Text(text, style: style);
}

buildTextWithIconItem(
    {required String text,
    required String imagePath,
    required Color color,
    required TextStyle style}) {
  return Row(children: [
    Image.asset(imagePath, width: 5.w, height: 5.h, color: color),
    SizedBox(width: 3.w),
    Expanded(child: Text(text, style: style))
  ]);
}



/*
buildTextWithIconItem(
    {required String text,
    required String imagePath,
      required Color color,
    required TextStyle style}) {
  return Padding(
      padding: EdgeInsets.symmetric(vertical: 0.5.h),
      child: Row(children: [
        Image.asset(imagePath, width: 5.w, height: 5.h,color: color,),
        SizedBox(width: 3.w),
        Text(text, style: style)
      ]));
}
*/
