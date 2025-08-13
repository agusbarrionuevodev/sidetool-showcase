import 'package:flutter/material.dart';
import 'package:pinapp/core/theme/theme_extensions.dart';

class InfoCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;
  final BoxBorder? border;

  const InfoCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.backgroundColor,
    this.borderRadius,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: margin ?? EdgeInsets.zero,
      child: Container(
        padding: padding ?? EdgeInsets.all(context.spacing.xl),
        decoration: BoxDecoration(
          color: backgroundColor ?? context.appColors.background,
          borderRadius: borderRadius ?? BorderRadius.circular(context.radius.sm),
          border: border ?? Border.all(color: context.appColors.border),
        ),
        child: child,
      ),
    );
  }
} 