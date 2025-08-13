import 'package:pinapp/features/posts/domain/entities/post_entity.dart';
import 'package:pinapp/features/posts/domain/repositories/posts_repository.dart';
import 'package:pinapp/features/posts/data/datasources/posts_remote_data_source.dart';
import 'package:pinapp/features/posts/data/mappers/post_mapper.dart';

class PostsRepositoryImpl implements PostsRepository {
  final PostsRemoteDataSource remoteDataSource;

  PostsRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<PostEntity>> fetchPosts() async {
    final models = await remoteDataSource.getPosts();
    return models.map((m) => m.toEntity()).toList();
  }
}

