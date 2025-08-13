import 'package:pinapp/features/posts/domain/entities/post_entity.dart';

abstract class PostsRepository {
  Future<List<PostEntity>> fetchPosts();
}

