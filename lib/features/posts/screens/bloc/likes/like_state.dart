import 'package:equatable/equatable.dart';

abstract class LikeState extends Equatable {
  const LikeState();

  @override
  List<Object?> get props => [];
}

class LikeInitial extends LikeState {}

class LikeLoaded extends LikeState {
  final Map<int, bool> likes;
  final Map<int, int> likeCounts;

  const LikeLoaded(this.likes, this.likeCounts);

  bool isLiked(int postId) => likes[postId] ?? false;
  
  int getLikeCount(int postId) => likeCounts[postId] ?? 0;

  LikeLoaded copyWith({
    Map<int, bool>? likes,
    Map<int, int>? likeCounts,
  }) {
    return LikeLoaded(
      likes ?? this.likes,
      likeCounts ?? this.likeCounts,
    );
  }

  @override
  List<Object?> get props => [likes, likeCounts];
} 