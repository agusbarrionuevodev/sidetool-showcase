import 'package:flutter_bloc/flutter_bloc.dart';
import 'like_event.dart';
import 'like_state.dart';

class LikeBloc extends Bloc<LikeEvent, LikeState> {
  LikeBloc() : super(LikeInitial()) {
    on<InitializeLikes>(_onInitializeLikes);
    on<TogglePostLike>(_onTogglePostLike);
  }

  void _onInitializeLikes(InitializeLikes event, Emitter<LikeState> emit) {
    emit(LikeLoaded(
      Map.from(event.likes),
      Map.from(event.likeCounts),
    ));
  }

  void _onTogglePostLike(TogglePostLike event, Emitter<LikeState> emit) {
    // Initialize state if it doesn't exist
    if (state is! LikeLoaded) {
      emit(LikeLoaded({}, {}));
    }
    
    final currentState = state as LikeLoaded;
    final currentLikes = Map<int, bool>.from(currentState.likes);
    final currentCounts = Map<int, int>.from(currentState.likeCounts);
    
    final wasLiked = currentLikes[event.postId] ?? false;
    
    // Toggle the like status
    currentLikes[event.postId] = !wasLiked;
    
    // Update like count
    final currentCount = currentCounts[event.postId] ?? 0;
    currentCounts[event.postId] = wasLiked ? (currentCount - 1).clamp(0, 999) : currentCount + 1;
    
    emit(LikeLoaded(currentLikes, currentCounts));
  }
} 