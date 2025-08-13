import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pinapp/core/theme/theme.dart';
import 'package:pinapp/core/di/injection.dart';
import 'package:pinapp/core/constants/constants.dart';
import 'package:pinapp/features/posts/screens/bloc/posts/posts_bloc.dart';
import 'package:pinapp/features/posts/screens/bloc/posts/posts_event.dart';
import 'package:pinapp/features/posts/screens/bloc/posts/posts_state.dart';
import 'package:pinapp/features/posts/screens/bloc/likes/like_bloc.dart';
import 'package:pinapp/features/posts/screens/bloc/likes/like_event.dart';
import 'package:pinapp/core/navigation/app_routes.dart';
import 'package:pinapp/features/posts/widgets/common_widgets.dart';

class PostsScreen extends StatelessWidget {
  const PostsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<PostsBloc>()..add(LoadPosts()),
      child: const PostsView(),
    );
  }
}

class PostsView extends StatelessWidget {
  const PostsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.postsTitle),
        actions: [
          BlocBuilder<PostsBloc, PostsState>(
            builder: (context, state) {
              if (state is PostsLoaded) {
                return CountBadge(
                  count: state.filteredPosts.length,
                  label: AppConstants.postsLabel,
                  padding: EdgeInsets.only(right: context.spacing.lg),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          SearchWidget(
            onSearchChanged: (query) {
              context.read<PostsBloc>().add(FilterPosts(query));
            },
          ),
          Expanded(
            child: BlocBuilder<PostsBloc, PostsState>(
              builder: (context, state) {
                if (state is PostsLoading) {
                  return const LoadingWidget(message: AppConstants.loadingPostsMessage);
                } else if (state is PostsLoaded) {
                  if (state.filteredPosts.isEmpty) {
                    return EmptyStateWidget(
                      icon: state.searchQuery != null 
                          ? Icons.search_off 
                          : Icons.article_outlined,
                      title: state.searchQuery != null
                          ? '${AppConstants.noPostsFoundTitle}${state.searchQuery}"'
                          : AppConstants.noPostsTitle,
                      message: state.searchQuery != null
                          ? AppConstants.noPostsFoundMessage
                          : AppConstants.noPostsMessage,
                    );
                  }
                  
                  return RefreshIndicator(
                    onRefresh: () async {
                      context.read<PostsBloc>().add(LoadPosts());
                    },
                    child: ListView.builder(
                        padding: EdgeInsets.symmetric(vertical: context.spacing.sm),
                        itemCount: state.filteredPosts.length,
                        itemBuilder: (context, index) {
                          final post = state.filteredPosts[index];
                          return Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: context.spacing.lg,
                              vertical: context.spacing.xs,
                            ),
                            child: PostCard(
                              post: post,
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  AppRoutes.postDetails,
                                  arguments: post,
                                );
                              },
                              onLikeToggle: () {
                                context.read<LikeBloc>().add(TogglePostLike(post.id));
                              },
                            ),
                          );
                        },
                      ),
                    );
                } else if (state is PostsError) {
                  return ErrorDisplayWidget(
                    title: AppConstants.errorTitle,
                    message: AppConstants.postsErrorMessage,
                    onRetry: () {
                      context.read<PostsBloc>().add(LoadPosts());
                    },
                  );
                }
                
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
} 