import 'package:pinapp/features/posts/domain/entities/comment_entity.dart';

abstract class CommentsState {}

class CommentsInitial extends CommentsState {}

class CommentsLoading extends CommentsState {}

class CommentsLoaded extends CommentsState {
  final List<CommentEntity> comments;
  final int postId;

  CommentsLoaded({
    required this.comments,
    required this.postId,
  });

  CommentsLoaded copyWith({
    List<CommentEntity>? comments,
    int? postId,
  }) {
    return CommentsLoaded(
      comments: comments ?? this.comments,
      postId: postId ?? this.postId,
    );
  }
}

class CommentsError extends CommentsState {
  final String message;
  final int postId;

  CommentsError(this.message, this.postId);
} 