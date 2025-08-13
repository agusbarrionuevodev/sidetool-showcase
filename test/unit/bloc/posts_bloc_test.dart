import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:pinapp/features/posts/screens/bloc/posts/posts_bloc.dart';
import 'package:pinapp/features/posts/screens/bloc/posts/posts_event.dart';
import 'package:pinapp/features/posts/screens/bloc/posts/posts_state.dart';
import 'package:pinapp/features/posts/domain/entities/post_entity.dart';
import 'package:pinapp/features/posts/domain/usecases/get_posts.dart';
import 'package:pinapp/features/posts/domain/repositories/posts_repository.dart';

void main() {
  group('PostsBloc Unit Test', () {
    late GetPostsUseCase getPostsUseCase;
    late PostsBloc postsBloc;

    setUp(() {
      // Stub for GetPostsUseCase
      getPostsUseCase = _StubGetPostsUseCase(() async => []);
      postsBloc = PostsBloc(getPostsUseCase);
    });

    tearDown(() {
      postsBloc.close();
    });

    test('initial state is PostsInitial', () {
      expect(postsBloc.state, equals(PostsInitial()));
    });

    blocTest<PostsBloc, PostsState>(
      'loads posts successfully',
      build: () {
        getPostsUseCase = _StubGetPostsUseCase(() async => const [
          PostEntity(id: 1, userId: 1, title: 'Test Post', body: 'Test Body'),
        ]);
        return PostsBloc(getPostsUseCase);
      },
      act: (bloc) => bloc.add(LoadPosts()),
      expect: () => [
        PostsLoading(),
        isA<PostsLoaded>().having((state) => state.posts.length, 'posts count', 1),
      ],
    );

    blocTest<PostsBloc, PostsState>(
      'handles load posts error',
      build: () {
        getPostsUseCase = _StubGetPostsUseCase(() async => throw Exception('Network error'));
        return PostsBloc(getPostsUseCase);
      },
      act: (bloc) => bloc.add(LoadPosts()),
      expect: () => [
        PostsLoading(),
        isA<PostsError>().having((state) => state.message, 'error message', contains('Network error')),
      ],
    );

    blocTest<PostsBloc, PostsState>(
      'filters posts by search query',
      build: () => postsBloc,
      seed: () => PostsLoaded(
        posts: [
          const PostEntity(id: 1, userId: 1, title: 'Flutter Tutorial', body: 'Learn Flutter'),
          const PostEntity(id: 2, userId: 1, title: 'Dart Guide', body: 'Dart basics'),
        ],
        filteredPosts: [
          const PostEntity(id: 1, userId: 1, title: 'Flutter Tutorial', body: 'Learn Flutter'),
          const PostEntity(id: 2, userId: 1, title: 'Dart Guide', body: 'Dart basics'),
        ],
      ),
      act: (bloc) => bloc.add(FilterPosts('Flutter')),
      expect: () => [
        isA<PostsLoaded>()
            .having((state) => state.filteredPosts.length, 'filtered posts count', 1)
            .having((state) => state.searchQuery, 'search query', 'flutter'),
      ],
    );
  });
} 

class _StubGetPostsUseCase implements GetPostsUseCase {
  final Future<List<PostEntity>> Function() _impl;
  _StubGetPostsUseCase(this._impl);

  @override
  Future<List<PostEntity>> call() => _impl();

  @override
  PostsRepository get repository => throw UnimplementedError();
}