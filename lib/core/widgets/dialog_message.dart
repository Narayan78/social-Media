import 'package:flutter/material.dart';
import 'package:social_media/core/theme/colors.dart';
import 'package:social_media/core/widgets/custom_button.dart';

class SuccessDialog {
  static Future<void> show(
    BuildContext context, {
    String title = "Success!",
    required String message,
    String buttonText = "OK",
    Function? onButtonPressed,
  }) {
    return showDialog(
      barrierColor: Colors.transparent.withValues(alpha: 0.78),
      context: context,
      barrierDismissible: true,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColor.information,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check, color: Colors.white, size: 35),
                ),
                const SizedBox(height: 24),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  message,
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),

                customButton(
                  text: "Ok",
                  onPressed:
                      onButtonPressed ??
                      () {
                        Navigator.of(context).pop();
                      },
                ),
              ],
            ),
          ),
    );
  }
}
