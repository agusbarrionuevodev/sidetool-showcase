import 'package:pinapp/features/posts/domain/entities/comment_entity.dart';

abstract class CommentsRepository {
  Future<List<CommentEntity>> fetchCommentsByPost(int postId);
}

