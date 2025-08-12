import 'package:flutter/material.dart';
import 'package:social_media/core/theme/colors.dart';
import 'package:social_media/core/theme/text_styles.dart';

Widget customTextField({
  required TextEditingController controller,
  required BuildContext context,
  required String hintText,
  FocusNode? focusNode,
  double? horizontalPadding,
  double? verticalPadding,
  IconData? icon,
  int? maxLines,
  bool? isPassword,
  Widget? suffixIcon,
  bool? isDisabled,
  String? title,
  int? maxlength,
  bool? isEnabled,
  String? Function(String?)? validator,
  Color? filledColor,
  String? errorText,
  // onPressed is a function that takes no arguments and returns void
  void Function()? onPressed,
  void Function(String)? onChanged,
  GlobalKey<FormState>? formkey,
  TextInputType? keyboardType,
}) {
  return Padding(
    padding: EdgeInsets.symmetric(
      horizontal: horizontalPadding ?? 0.0,
      vertical: verticalPadding ?? 0.0,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        title != null
            ? Text(
              title,
              style: AppTextStyles.h4Medium.copyWith(
                color: AppColor.neutralGrey,
              ),
            )
            : const SizedBox(),
        Padding(
          padding: const EdgeInsets.only(top: 3.0),
          child: TextFormField(
            onTapOutside: (event) {
              FocusScope.of(context).unfocus();
            },
            focusNode: focusNode,
            onChanged: onChanged,
            enabled: isEnabled ?? true,
            maxLength: maxlength,
            keyboardType: keyboardType,
            key: formkey,
            validator: validator,
            onTap: onPressed,
            readOnly: isDisabled ?? false,
            maxLines: maxLines ?? 1,
            controller: controller,
            obscureText: isPassword ?? false,
            decoration: InputDecoration(
              errorText: errorText,
              counterText: "",
              fillColor: filledColor,
              filled: filledColor != null ? true : false,
              // focusColor: Colors.grey.shade800,
              suffixIcon: suffixIcon,
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: AppColor.neutralGreyMedium.withValues(alpha: 0.7),
                ),
                borderRadius: BorderRadius.circular(4),
              ),
              hintText: hintText,
              hintStyle: AppTextStyles.h4Regular.copyWith(
                color: AppColor.neutralGreyMedium,
              ),
              iconColor: AppColor.primary,
              prefixIcon:
                  icon != null
                      ? Icon(icon, size: 20, color: AppColor.neutralGreyMedium)
                      : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey.shade200),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey.shade500),
              ),

              contentPadding: const EdgeInsets.only(
                left: 10,
                top: 13,
                bottom: 13,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
