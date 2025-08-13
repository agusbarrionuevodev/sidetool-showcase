import 'package:pinapp/features/posts/domain/entities/comment_entity.dart';
import 'package:pinapp/features/posts/domain/repositories/comments_repository.dart';
import 'package:pinapp/features/posts/data/datasources/comments_native_data_source.dart';
import 'package:pinapp/features/posts/data/mappers/comment_mapper.dart';

class CommentsRepositoryImpl implements CommentsRepository {
  final CommentsNativeDataSource nativeDataSource;

  CommentsRepositoryImpl(this.nativeDataSource);

  @override
  Future<List<CommentEntity>> fetchCommentsByPost(int postId) async {
    final models = await nativeDataSource.getCommentsByPost(postId);
    return models.map((m) => m.toEntity()).toList();
  }
}

