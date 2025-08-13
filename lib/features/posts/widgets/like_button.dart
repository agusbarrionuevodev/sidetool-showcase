import 'package:flutter/material.dart';
import 'package:pinapp/core/theme/theme_extensions.dart';
import 'package:pinapp/core/constants/constants.dart';

class LikeButton extends StatelessWidget {
  final bool isLiked;
  final VoidCallback onPressed;
  final String? tooltip;

  const LikeButton({
    super.key,
    required this.isLiked,
    required this.onPressed,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    final semanticLabel = isLiked 
        ? AppConstants.unlikeSemanticLabel 
        : AppConstants.likeSemanticLabel;
    
    final tooltipText = tooltip ?? 
        (isLiked ? AppConstants.unlikeTooltip : AppConstants.likeTooltip);

    return Semantics(
      label: semanticLabel,
      hint: isLiked ? AppConstants.unlikeHintText : AppConstants.likeHintText,
      button: true,
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(
          isLiked ? Icons.favorite : Icons.favorite_border,
          color: isLiked ? context.appColors.error : null,
        ),
        tooltip: tooltipText,
        constraints: const BoxConstraints(
          minWidth: 48,
          minHeight: 48,
        ),
      ),
    );
  }
} 