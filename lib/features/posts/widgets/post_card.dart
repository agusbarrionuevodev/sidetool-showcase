import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pinapp/features/posts/screens/bloc/likes/like_bloc.dart';
import 'package:pinapp/features/posts/screens/bloc/likes/like_state.dart';
import 'package:pinapp/features/posts/domain/entities/post_entity.dart';
import 'package:pinapp/core/theme/theme.dart';
import 'package:pinapp/core/constants/constants.dart';
import 'count_badge.dart';
import 'like_button.dart';
import 'post_content_widget.dart';
import 'post_info_widget.dart';

class PostCard extends StatelessWidget {
  final PostEntity post;
  final VoidCallback? onTap;
  final VoidCallback? onLikeToggle;

  const PostCard({
    super.key,
    required this.post,
    this.onTap,
    this.onLikeToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: EdgeInsets.zero,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(context.spacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildPostInfo(),
              SizedBox(height: context.spacing.sm),
              _buildPostContent(),
              SizedBox(height: context.spacing.sm),
              _buildPostActions(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPostInfo() {
    return PostInfoWidget(post: post);
  }

  Widget _buildPostContent() {
    return PostContentWidget(post: post);
  }

  Widget _buildPostActions(BuildContext context) {
    return BlocBuilder<LikeBloc, LikeState>(
      builder: (context, likeState) {
        final isLiked = likeState is LikeLoaded 
            ? likeState.isLiked(post.id) 
            : false;
        final likeCount = likeState is LikeLoaded 
            ? likeState.getLikeCount(post.id) 
            : 0; 
            
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            LikeButton(
              isLiked: isLiked,
              onPressed: onLikeToggle ?? () {},
              tooltip: isLiked 
                  ? AppConstants.unlikeTooltip 
                  : AppConstants.likeTooltip,
            ),
            CountBadge(
              count: likeCount,
              label: AppConstants.likesLabel,
            ),
          ],
        );
      },
    );
  }
} 