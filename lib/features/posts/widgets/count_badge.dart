import 'package:flutter/material.dart';
import 'package:pinapp/core/theme/theme_extensions.dart';

class CountBadge extends StatelessWidget {
  final int count;
  final String label;
  final EdgeInsetsGeometry? padding;

  const CountBadge({
    super.key,
    required this.count,
    required this.label,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.only(right: context.spacing.sm),
      child: Center(
        child: Text(
          '$count $label',
          style: context.textTheme.titleSmall?.copyWith(color: Colors.black),
        ),
      ),
    );
  }
} 