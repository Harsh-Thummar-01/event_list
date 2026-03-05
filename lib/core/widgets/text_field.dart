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
    this.hoverColor,
    this.focusColor,
    this.obscureText = false,
    this.suffixIcon,
    this.fillColor,
    this.borderRadius,
    this.contentPadding,
    this.maxLines = 1,
    this.validator,
    this.onTap,
    this.idRead,
    this.inputFormatters,
    this.onChanged,
    this.focusNode,
    this.initializeText,
    this.textInputAction = TextInputAction.next,
    this.onFieldSubmitted,
  });

  final TextInputType? textInputType;
  final TextEditingController controller;
  final Widget? prefixIcon;
  final String? initializeText;
  final String hintText;
  final FocusNode? focusNode;
  final int maxLines;
  final InputBorder? inputBorder;
  final Color? hoverColor;
  final double? borderRadius;
  final Color? focusColor;
  final Color? fillColor;
  final bool obscureText;
  final bool? idRead;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final void Function(String?)? onChanged;
  final void Function()? onTap;
  final void Function(String)? onFieldSubmitted;
  final EdgeInsetsGeometry? contentPadding;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputAction textInputAction;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: initializeText,
      controller: controller,
      onTap: onTap,
      obscureText: obscureText,
      keyboardType: textInputType ?? TextInputType.text,
      maxLines: maxLines,
      validator: validator,
      focusNode: focusNode,
      onChanged: onChanged,
      onFieldSubmitted: onFieldSubmitted,
      readOnly: idRead ?? false,
      cursorColor: AppColor.primaryColor,
      inputFormatters: inputFormatters,
      textInputAction: textInputAction,
      decoration: InputDecoration(
        contentPadding:
            contentPadding ??
            const EdgeInsets.only(left: 20, right: 20, top: 10, bottom: 10),
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        hintText: hintText,
        hintStyle: const TextStyle(
          fontSize: 15,
          fontFamily: 'Satoshi',
          fontWeight: FontWeight.w400,
          color: AppColor.textColor,
        ),
        border: inputBorder ?? InputBorder.none,
        hoverColor: hoverColor,
        focusColor: focusColor,
        filled: true,
        fillColor: fillColor ?? AppColor.white,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 50),
          borderSide: BorderSide(width: 2, color: AppColor.grey200),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 50),
          borderSide: BorderSide(width: 2, color: AppColor.grey200),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 50),
          borderSide: BorderSide(width: 2, color: AppColor.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 50),
          borderSide: BorderSide(width: 2, color: AppColor.red),
        ),
      ),
    );
  }
}
