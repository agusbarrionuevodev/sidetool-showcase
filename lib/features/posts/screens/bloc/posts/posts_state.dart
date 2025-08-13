import 'package:equatable/equatable.dart';
import 'package:pinapp/features/posts/domain/entities/post_entity.dart';

abstract class PostsState extends Equatable {
  const PostsState();

  @override
  List<Object?> get props => [];
}

class PostsInitial extends PostsState {}

class PostsLoading extends PostsState {}

class PostsLoaded extends PostsState {
  final List<PostEntity> posts;
  final List<PostEntity> filteredPosts;
  final String? searchQuery;

  const PostsLoaded({
    required this.posts,
    required this.filteredPosts,
    this.searchQuery,
  });

  PostsLoaded copyWith({
    List<PostEntity>? posts,
    List<PostEntity>? filteredPosts,
    String? searchQuery,
    bool clearSearchQuery = false,
  }) {
    return PostsLoaded(
      posts: posts ?? this.posts,
      filteredPosts: filteredPosts ?? this.filteredPosts,
      searchQuery: clearSearchQuery ? null : (searchQuery ?? this.searchQuery),
    );
  }

  @override
  List<Object?> get props => [posts, filteredPosts, searchQuery];
}

class PostsError extends PostsState {
  final String message;

  const PostsError(this.message);

  @override
  List<Object?> get props => [message];
} 