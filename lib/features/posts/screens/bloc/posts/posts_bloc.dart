import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pinapp/features/posts/domain/usecases/get_posts.dart';
import 'posts_event.dart';
import 'posts_state.dart';

class PostsBloc extends Bloc<PostsEvent, PostsState> {
  final GetPostsUseCase _getPosts;

  PostsBloc(this._getPosts) : super(PostsInitial()) {
    on<LoadPosts>(_onLoadPosts);
    on<FilterPosts>(_onFilterPosts);
  }

  Future<void> _onLoadPosts(LoadPosts event, Emitter<PostsState> emit) async {
    emit(PostsLoading());
    
    try {
      final posts = await _getPosts();
      emit(PostsLoaded(
        posts: posts,
        filteredPosts: posts,
      ));
    } catch (e) {
      emit(PostsError(e.toString()));
    }
  }

  void _onFilterPosts(FilterPosts event, Emitter<PostsState> emit) {
    if (state is PostsLoaded) {
      final currentState = state as PostsLoaded;
      final query = event.query.toLowerCase();
      
      if (query.isEmpty) {
        emit(currentState.copyWith(
          filteredPosts: currentState.posts,
          clearSearchQuery: true,
        ));
      } else {
        final filtered = currentState.posts.where((post) {
          return post.title.toLowerCase().contains(query) ||
                 post.body.toLowerCase().contains(query);
        }).toList();
        
        emit(currentState.copyWith(
          filteredPosts: filtered,
          searchQuery: query,
        ));
      }
    }
  }
} 