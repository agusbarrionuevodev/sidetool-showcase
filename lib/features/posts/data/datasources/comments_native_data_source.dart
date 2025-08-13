import 'package:pinapp/core/services/models/comment.dart';
import 'package:pinapp/core/services/native_service.dart';

abstract class CommentsNativeDataSource {
  Future<List<Comment>> getCommentsByPost(int postId);
}

class CommentsNativeDataSourceImpl implements CommentsNativeDataSource {
  final NativeService nativeService;

  CommentsNativeDataSourceImpl(this.nativeService);

  @override
  Future<List<Comment>> getCommentsByPost(int postId) {
    return nativeService.getComments(postId);
  }
}

