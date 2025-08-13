import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pinapp/features/posts/widgets/common_widgets.dart';
import 'package:pinapp/features/posts/domain/entities/post_entity.dart';
import 'package:pinapp/core/di/injection.dart';
import 'package:pinapp/core/theme/theme.dart';
import 'package:pinapp/core/constants/constants.dart';
import 'package:pinapp/features/posts/screens/bloc/comments/comments_bloc.dart';
import 'package:pinapp/features/posts/screens/bloc/comments/comments_event.dart';
import 'package:pinapp/features/posts/screens/bloc/comments/comments_state.dart';
import 'package:pinapp/features/posts/screens/bloc/likes/like_bloc.dart';
import 'package:pinapp/features/posts/screens/bloc/likes/like_event.dart';
import 'package:pinapp/features/posts/screens/bloc/likes/like_state.dart';

class PostDetailScreen extends StatelessWidget {
  final PostEntity post;

  const PostDetailScreen({
    super.key,
    required this.post,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<CommentsBloc>()..add(LoadComments(post.id)),
      child: PostDetailView(post: post),
    );
  }
}

class PostDetailView extends StatelessWidget {
  final PostEntity post;

  const PostDetailView({
    super.key,
    required this.post,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.postDetailsAppBarTitle),
        actions: [
          BlocBuilder<LikeBloc, LikeState>(
            builder: (context, likeState) {
              final isLiked = likeState is LikeLoaded ? likeState.isLiked(post.id) : false;
              return LikeButton(
                isLiked: isLiked,
                onPressed: () {
                  context.read<LikeBloc>().add(TogglePostLike(post.id));
                },
              );
            },
          ),
              BlocBuilder<CommentsBloc, CommentsState>(
                builder: (context, state) {
                  if (state is CommentsLoaded) {
                    return CountBadge(
                      count: state.comments.length,
                      label: AppConstants.commentsLabel,
                      padding: EdgeInsets.only(right: context.spacing.lg),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ],
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(context.spacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PostInfoWidget(post: post),
                SizedBox(height: context.spacing.md),
                PostContentWidget(post: post),
                SizedBox(height: context.spacing.lg),
                SectionHeader(
                  icon: Icons.comment_outlined,
                  title: AppConstants.commentsTitle,
                ),
                SizedBox(height: context.spacing.md),
                BlocBuilder<CommentsBloc, CommentsState>(
                  builder: (context, state) {
                    if (state is CommentsLoading) {
                      return const LoadingWidget(
                        message: AppConstants.loadingCommentsMessage,
                      );
                    } else if (state is CommentsLoaded) {
                      if (state.comments.isEmpty) {
                        return const EmptyStateWidget(
                          icon: Icons.comment_outlined,
                          title: AppConstants.noCommentsTitle,
                          message: AppConstants.noCommentsMessage,
                        );
                      }
                      
                      return Column(
                        children: state.comments.map((comment) {
                          return Padding(
                            padding: EdgeInsets.only(bottom: context.spacing.md),
                            child: InfoCard(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 16,
                                        backgroundColor: Theme.of(context).primaryColor.withValues(alpha: 0.2),
                                        child: Text(
                                          comment.name.isNotEmpty ? comment.name[0].toUpperCase() : AppConstants.unknownUserFallback,
                                          style: TextStyle(
                                            color: Theme.of(context).primaryColor,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: context.spacing.sm),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              comment.name,
                                              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            Text(
                                              comment.email,
                                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                                color: Colors.grey[600],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: context.spacing.sm),
                                  Text(
                                    comment.body,
                                    style: Theme.of(context).textTheme.bodyMedium,
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    } else if (state is CommentsError) {
                      return ErrorDisplayWidget(
                        title: AppConstants.commentsErrorTitle,
                        message: AppConstants.commentsErrorMessage,
                        onRetry: () {
                          context.read<CommentsBloc>().add(LoadComments(post.id));
                        },
                      );
                    }
                    
                    return const SizedBox.shrink();
                  },
                ),
              ],
            ),
          ),
        );
  }
} 