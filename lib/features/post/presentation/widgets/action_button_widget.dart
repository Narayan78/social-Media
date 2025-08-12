import 'package:flutter/material.dart';
import 'package:social_media/core/theme/colors.dart';
import 'package:social_media/core/theme/text_styles.dart';

Widget buildActionButton({
  required IconData icon,
  required String label,
  required VoidCallback onTap,
}) {
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(8),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: AppColor.neutralGrey),
          const SizedBox(width: 4),
          Text(
            label,
            style: AppTextStyles.labelRegular.copyWith(
              color: AppColor.neutralGrey,
            ),
          ),
        ],
      ),
    ),
  );
}
