import 'package:pinapp/core/services/api_service.dart';
import 'package:pinapp/core/services/models/post.dart';

abstract class PostsRemoteDataSource {
  Future<List<Post>> getPosts();
}

class PostsRemoteDataSourceImpl implements PostsRemoteDataSource {
  final ApiService apiService;

  PostsRemoteDataSourceImpl(this.apiService);

  @override
  Future<List<Post>> getPosts() {
    return apiService.getPosts();
  }
}

