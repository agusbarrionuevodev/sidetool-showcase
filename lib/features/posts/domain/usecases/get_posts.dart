import 'package:pinapp/features/posts/domain/entities/post_entity.dart';
import 'package:pinapp/features/posts/domain/repositories/posts_repository.dart';

class GetPostsUseCase {
  final PostsRepository repository;

  const GetPostsUseCase(this.repository);

  Future<List<PostEntity>> call() {
    return repository.fetchPosts();
  }
}

