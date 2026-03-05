import 'package:event_list_task/core/theme/app_color.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Widget circularProgress({
  Color? color,
  bool isCupertino = false,
  Color? backgroundColor,
  double? strokeWidth,
  StrokeCap? strokeCap,
}) {
  return isCupertino
      ? CupertinoActivityIndicator(color: color ?? AppColor.primaryColor)
      : CircularProgressIndicator(
          color: color ?? AppColor.primaryColor,
          backgroundColor: backgroundColor,
          strokeWidth: strokeWidth ?? 4.0,
          strokeCap: strokeCap,
        );
}
