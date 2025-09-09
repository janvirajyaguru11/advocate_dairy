import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/resource/resources.dart';

class CommonTextFormFiled extends StatelessWidget {
  final String? hintText;
  final String? labelText;
  final TextEditingController? controller;
  final FormFieldValidator<String?>? validator;
  final TextInputType? keyboardType;
  final int? maxLength;
  final int? maxLines;
  final int? minLines;
  final Widget? prefix;
  final Widget? suffixIcon;
  final VoidCallback? onSuffixIconPressed;
  final bool? obscureText;
  final TextCapitalization? textCapitalization;
  final ValueChanged<String>? onChanged;
  final InputDecoration? decoration;
  final VoidCallback? onTap;
  final bool? isReadOnly;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onFieldSubmitted;
  final List<TextInputFormatter>? inputFormatters;

  const CommonTextFormFiled(
      {super.key,
      this.hintText,
      required this.controller,
      this.validator,
      this.keyboardType,
      this.maxLength,
      this.maxLines,
      this.minLines,
      this.prefix,
      this.suffixIcon,
      this.onSuffixIconPressed,
      this.obscureText,
      this.textCapitalization,
      this.onChanged,
      this.isReadOnly,
      this.onTap,
      this.decoration,
      this.labelText,
      this.inputFormatters,
      this.textInputAction,
      this.onFieldSubmitted});

  OutlineInputBorder textBoxBorder({Color? color}) {
    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: color ?? R.colors.grey));
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
        textCapitalization: textCapitalization ?? TextCapitalization.none,
        controller: controller,
        keyboardType: keyboardType ?? TextInputType.multiline,
        maxLength: maxLength,
        minLines: minLines,
        maxLines: (obscureText ?? false) ? 1 : maxLines,
        obscureText: obscureText ?? false,
        decoration: textBoxDecoration(),
        validator: validator,
        inputFormatters: inputFormatters,
        onChanged: onChanged,
        readOnly: isReadOnly ?? false,
        onTap: onTap,
        textInputAction: textInputAction,
        onFieldSubmitted: onFieldSubmitted);
  }

  InputDecoration textBoxDecoration() {
    return InputDecoration(
        counterText: "",
        hintText: hintText,
        labelText: labelText,
        labelStyle: R.styles.grey_15_400,
        hintStyle: R.styles.grey_15_400,
        isDense: true,
        // contentPadding: const EdgeInsets.symmetric(vertical: 2.0, ),
        prefixIcon: prefix,
        suffixIcon: suffixIcon != null
            ? InkWell(onTap: onSuffixIconPressed, child: suffixIcon)
            : null,
        border: textBoxBorder(),
        enabledBorder: textBoxBorder(),
        focusedBorder: textBoxBorder(color: R.colors.grey),
        errorBorder: textBoxBorder(color: R.colors.darkRed),
        focusedErrorBorder: textBoxBorder(),
        errorStyle: TextStyle(color: R.colors.darkRed));
  }
}
