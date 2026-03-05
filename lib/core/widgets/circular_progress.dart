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
      ? CupertinoActivityIndicator(color: color ?? Colors.white)
      : CircularProgressIndicator(
          color: color ?? Colors.white,
          backgroundColor: backgroundColor,
          strokeWidth: strokeWidth ?? 4.0,
          strokeCap: strokeCap,
        );
}
