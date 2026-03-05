import 'package:event_list_task/core/theme/app_color.dart';
import 'package:flutter/material.dart';

class TextView extends StatelessWidget {
  const TextView({
    required this.text,
    super.key,
    this.fontSize,
    this.fontWeight,
    this.textColor,
    this.fontFamily,
    this.maxLine,
    this.overflow,
    this.textAlign,
    this.height,
    this.textDecoration,
  });

  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? textColor;
  final String? fontFamily;
  final int? maxLine;
  final TextOverflow? overflow;
  final TextAlign? textAlign;
  final double? height;
  final TextDecoration? textDecoration;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: maxLine,
      overflow: overflow,
      textAlign: textAlign,
      style: TextStyle(
        decoration: textDecoration,
        color: textColor ?? AppColor.textColor,
        fontSize: fontSize ?? 14,
        fontWeight: fontWeight ?? FontWeight.w500,
        fontFamily: fontFamily ?? 'Satoshi',
        height: height ?? 1.2,
      ),
    );
  }
}
