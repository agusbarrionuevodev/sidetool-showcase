import 'package:flutter/material.dart';
import 'package:pinapp/core/theme/theme_extensions.dart';

class SectionHeader extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color? iconColor;
  final Color? backgroundColor;

  const SectionHeader({
    super.key,
    required this.icon,
    required this.title,
    this.iconColor,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(context.spacing.sm),
          decoration: BoxDecoration(
            color: backgroundColor ?? context.appColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(context.radius.sm),
          ),
          child: Icon(
            icon,
            color: iconColor ?? context.appColors.primary,
            size: 20,
          ),
        ),
        SizedBox(width: context.spacing.md),
        Text(
          title,
          style: context.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
} 