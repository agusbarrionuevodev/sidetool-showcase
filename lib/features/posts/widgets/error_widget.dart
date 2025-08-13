import 'package:flutter/material.dart';
import 'package:pinapp/core/theme/theme_extensions.dart';
import 'package:pinapp/core/constants/constants.dart';

class ErrorDisplayWidget extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback? onRetry;
  final String? retryButtonText;
  final double? padding;

  const ErrorDisplayWidget({
    super.key,
    this.title = AppConstants.errorTitle,
    required this.message,
    this.onRetry,
    this.retryButtonText = AppConstants.retryButtonText,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(padding ?? context.spacing.xxxl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(context.spacing.xxl),
              decoration: BoxDecoration(
                color: context.appColors.error.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.error_outline,
                size: 64,
                color: context.appColors.error,
              ),
            ),
            SizedBox(height: context.spacing.xxl),
            Text(
              title,
              style: context.textTheme.titleMedium?.copyWith(
                color: context.appColors.error,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: context.spacing.md),
            Text(
              message,
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.appColors.secondaryText,
              ),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              SizedBox(height: context.spacing.xxl),
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: Text(retryButtonText!),
                style: appStyles.primaryButton,
              ),
            ],
          ],
        ),
      ),
    );
  }
} 