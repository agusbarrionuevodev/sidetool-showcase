import 'package:pinapp/core/services/models/comment.dart' as model;
import 'package:pinapp/features/posts/domain/entities/comment_entity.dart';

extension CommentModelMapper on model.Comment {
  CommentEntity toEntity() {
    return CommentEntity(
      id: id,
      postId: postId,
      name: name,
      email: email,
      body: body,
    );
  }
}

