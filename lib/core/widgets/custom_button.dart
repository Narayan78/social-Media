import 'package:flutter/material.dart';
import 'package:social_media/core/theme/colors.dart';

Widget customButton({
  String? text,
  required Function? onPressed,
  Icon? icon,
  Color? color,
  Color? textColor,
  double? width,
  double? height,
  double? fontSize,
  FontWeight? fontWeight,
  double? borderRadius,
  double? elevation,
  double? padding,
  double? margin,
}) {
  return Container(
    width: width ?? double.infinity,
    height: height ?? 48,
    margin: EdgeInsets.all(margin ?? 0),
    child: ElevatedButton(
      onPressed: onPressed == null ? null : () => onPressed(),
      style: ElevatedButton.styleFrom(
        backgroundColor: color ?? AppColor.primary,
        elevation: elevation,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 8),
        ),
      ),
      child:
          text != null
              ? Text(
                text,
                style: TextStyle(
                  color: textColor ?? Colors.white,
                  fontSize: fontSize ?? 16,
                  fontWeight: fontWeight ?? FontWeight.normal,
                ),
              )
              : Center(child: icon),
    ),
  );
}
