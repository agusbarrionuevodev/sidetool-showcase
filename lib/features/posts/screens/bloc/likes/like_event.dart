import 'package:equatable/equatable.dart';

abstract class LikeEvent extends Equatable {
  const LikeEvent();

  @override
  List<Object?> get props => [];
}

class TogglePostLike extends LikeEvent {
  final int postId;

  const TogglePostLike(this.postId);

  @override
  List<Object?> get props => [postId];
}

class InitializeLikes extends LikeEvent {
  final Map<int, bool> likes;
  final Map<int, int> likeCounts;

  const InitializeLikes(this.likes, this.likeCounts);

  @override
  List<Object?> get props => [likes, likeCounts];
} 