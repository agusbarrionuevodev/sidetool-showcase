import 'package:pinapp/features/posts/domain/entities/comment_entity.dart';
import 'package:pinapp/features/posts/domain/repositories/comments_repository.dart';

class GetCommentsUseCase {
  final CommentsRepository repository;

  const GetCommentsUseCase(this.repository);

  Future<List<CommentEntity>> call(int postId) {
    return repository.fetchCommentsByPost(postId);
  }
}

