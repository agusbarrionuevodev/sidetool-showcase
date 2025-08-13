import 'package:flutter/material.dart';
import 'package:pinapp/core/theme/theme_extensions.dart';
import 'package:pinapp/core/constants/constants.dart';

class LoadingWidget extends StatelessWidget {
  final String message;
  final double? padding;

  const LoadingWidget({
    super.key,
    this.message = AppConstants.loadingMessage,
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
            const CircularProgressIndicator(),
            SizedBox(height: context.spacing.lg),
            Text(
              message,
              style: context.textTheme.bodyLarge?.copyWith(
                color: context.appColors.secondaryText,
              ),
            ),
          ],
        ),
      ),
    );
  }
} 