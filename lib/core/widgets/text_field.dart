import 'package:event_list_task/core/theme/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CommonTextField extends StatelessWidget {
  const CommonTextField({
    required this.hintText,
    required this.controller,
    super.key,
    this.textInputType,
    this.prefixIcon,
    this.inputBorder,
    this.focusColor,
    this.obscureText = false,
    this.suffixIcon,
    this.fillColor,
    this.borderRadius,
    this.contentPadding,
    this.validator,
    this.onChanged,
    this.textInputAction = TextInputAction.next,
  });

  final TextInputType? textInputType;
  final TextEditingController controller;
  final Widget? prefixIcon;
  final String hintText;
  final InputBorder? inputBorder;
  final double? borderRadius;
  final Color? focusColor;
  final Color? fillColor;
  final bool obscureText;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final void Function(String?)? onChanged;
  final EdgeInsetsGeometry? contentPadding;
  final TextInputAction textInputAction;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: textInputType ?? TextInputType.text,

      validator: validator,
      onChanged: onChanged,
      cursorColor: AppColor.primaryColor,

      textInputAction: textInputAction,
      decoration: InputDecoration(
        contentPadding:
            contentPadding ??
            const EdgeInsets.only(left: 20, right: 20, top: 10, bottom: 10),
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        hintText: hintText,
        hintStyle: TextStyle(
          fontSize: 14,
          color: AppColor.textColor.withValues(alpha: 0.5),
        ),
        border: inputBorder ?? InputBorder.none,
        focusColor: focusColor,
        filled: true,
        fillColor: fillColor ?? AppColor.white,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 8),
          borderSide: BorderSide(width: 1, color: AppColor.grey200),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 8),
          borderSide: BorderSide(width: 1, color: AppColor.grey200),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 8),
          borderSide: BorderSide(width: 1, color: AppColor.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 8),
          borderSide: BorderSide(width: 1, color: AppColor.red),
        ),
      ),
    );
  }
}
