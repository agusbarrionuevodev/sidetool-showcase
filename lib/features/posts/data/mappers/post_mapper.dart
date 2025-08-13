import 'package:pinapp/core/services/models/post.dart' as model;
import 'package:pinapp/features/posts/domain/entities/post_entity.dart';

extension PostModelMapper on model.Post {
  PostEntity toEntity() {
    return PostEntity(
      id: id,
      userId: userId,
      title: title,
      body: body,
    );
  }
}

