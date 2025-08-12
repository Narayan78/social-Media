import 'package:flutter/material.dart';

class ErrorScreen extends StatelessWidget {
  final String? title;
  final String? message;
  final VoidCallback? onRetry;
  final VoidCallback? onGoBack;
  final VoidCallback? onGoHome;
  final IconData? icon;
  final bool showBackButton;
  final bool showHomeButton;
  final bool showRetryButton;

  const ErrorScreen({
    super.key,
    this.title,
    this.message,
    this.onRetry,
    this.onGoBack,
    this.onGoHome,
    this.icon,
    this.showBackButton = true,
    this.showHomeButton = true,
    this.showRetryButton = true,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading:
            showBackButton
                ? IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black87),
                  onPressed: () {
                    if (onGoBack != null) {
                      onGoBack!();
                    } else {
                      Navigator.of(context).pop();
                    }
                  },
                )
                : null,
        automaticallyImplyLeading: showBackButton,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const Spacer(flex: 2),

              // Error icon
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.red[50],
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon ?? Icons.error_outline,
                  size: 56,
                  color: Colors.red[400],
                ),
              ),

              const SizedBox(height: 32),

              // Error title
              Text(
                title ?? 'Something Went Wrong',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 16),

              // Error message
              Text(
                message ??
                    'We encountered an unexpected error. Please try again or go back to the previous screen.',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 48),

              // Action buttons
              _buildActionButtons(context),

              const Spacer(flex: 3),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Column(
      children: [
        // Primary button - Try Again (if retry is available)
        if (showRetryButton && onRetry != null)
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Try Again'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          )
        // If no retry, show Go Home as primary
        else if (showHomeButton)
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                if (onGoHome != null) {
                  onGoHome!();
                } else {
                  Navigator.of(
                    context,
                  ).pushNamedAndRemoveUntil('/', (route) => false);
                }
              },
              icon: const Icon(Icons.home),
              label: const Text('Go to Home'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),

        const SizedBox(height: 16),

        // Secondary buttons row
        Row(
          children: [
            // Go Back button
            if (showBackButton)
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    if (onGoBack != null) {
                      onGoBack!();
                    } else {
                      Navigator.of(context).pop();
                    }
                  },
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Go Back'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.grey[700],
                    side: BorderSide(color: Colors.grey[300]!),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

            // Spacing between buttons if both are shown
            if (showBackButton && showHomeButton && showRetryButton)
              const SizedBox(width: 16),

            // Go Home button (as secondary if retry exists)
            if (showHomeButton && showRetryButton)
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    if (onGoHome != null) {
                      onGoHome!();
                    } else {
                      Navigator.of(
                        context,
                      ).pushNamedAndRemoveUntil('/', (route) => false);
                    }
                  },
                  icon: const Icon(Icons.home),
                  label: const Text('Home'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.grey[700],
                    side: BorderSide(color: Colors.grey[300]!),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

// Extension for easy navigation to error screen
extension ErrorNavigation on BuildContext {
  void pushErrorScreen({
    String? title,
    String? message,
    VoidCallback? onRetry,
    VoidCallback? onGoBack,
    VoidCallback? onGoHome,
    IconData? icon,
    bool showBackButton = true,
    bool showHomeButton = true,
    bool showRetryButton = true,
  }) {
    Navigator.of(this).push(
      MaterialPageRoute(
        builder:
            (context) => ErrorScreen(
              title: title,
              message: message,
              onRetry: onRetry,
              onGoBack: onGoBack,
              onGoHome: onGoHome,
              icon: icon,
              showBackButton: showBackButton,
              showHomeButton: showHomeButton,
              showRetryButton: showRetryButton,
            ),
      ),
    );
  }

  void pushReplacementErrorScreen({
    String? title,
    String? message,
    VoidCallback? onRetry,
    VoidCallback? onGoBack,
    VoidCallback? onGoHome,
    IconData? icon,
    bool showBackButton = true,
    bool showHomeButton = true,
    bool showRetryButton = true,
  }) {
    Navigator.of(this).pushReplacement(
      MaterialPageRoute(
        builder:
            (context) => ErrorScreen(
              title: title,
              message: message,
              onRetry: onRetry,
              onGoBack: onGoBack,
              onGoHome: onGoHome,
              icon: icon,
              showBackButton: showBackButton,
              showHomeButton: showHomeButton,
              showRetryButton: showRetryButton,
            ),
      ),
    );
  }
}
