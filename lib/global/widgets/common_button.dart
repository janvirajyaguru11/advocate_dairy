import 'package:advocate_dairy/global/widgets/all_widgets.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../constants/resource/resources.dart';

class CommonButton extends StatelessWidget {
  final String buttonText;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final TextStyle? textStyle;
  final Widget? icon;
  final double? height;
  final Color? borderColor;

  const CommonButton(
      {super.key,
      required this.buttonText,
      required this.onPressed,
      this.backgroundColor,
      this.textColor,
      this.textStyle,
      this.icon,
      this.height,
      this.borderColor});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        width: double.infinity,
        child: ElevatedButton(
            onPressed: onPressed,
            style: ElevatedButton.styleFrom(
                backgroundColor: backgroundColor ?? R.colors.black54,
                foregroundColor: textColor ?? R.colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: borderColor != null
                        ? BorderSide(color: borderColor!, width: 1)
                        : BorderSide.none),
                padding: EdgeInsets.symmetric(vertical: height ?? 2.h),
                textStyle: textStyle ?? R.styles.font16_600,
                elevation: 0),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              if (icon != null) ...[icon!, SizedBox(width: 3.w)],
              buildText(
                  text: buttonText,
                  style: textStyle ??
                      TextStyle(color: textColor ?? R.colors.white))
            ])));
  }
}
