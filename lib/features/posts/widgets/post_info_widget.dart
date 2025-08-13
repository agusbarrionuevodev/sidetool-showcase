import 'package:flutter/material.dart';
import 'package:pinapp/features/posts/domain/entities/post_entity.dart';
import 'package:pinapp/core/theme/theme.dart';
import 'package:pinapp/core/constants/constants.dart';

class PostInfoWidget extends StatelessWidget {
  final PostEntity post;

  const PostInfoWidget({
    super.key,
    required this.post,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 16,
          backgroundColor: Theme.of(context).primaryColor.withValues(alpha: 0.2),
          child: Text(
            '${AppConstants.userAvatarPrefix}${post.userId}',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).primaryColor,
            ),
          ),
        ),
        SizedBox(width: context.spacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${AppConstants.userPrefix}${post.userId}',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                '${AppConstants.postPrefix}${post.id}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).textTheme.bodySmall?.color?.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
} 