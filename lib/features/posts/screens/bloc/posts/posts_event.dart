import 'package:equatable/equatable.dart';

abstract class PostsEvent extends Equatable {
  const PostsEvent();

  @override
  List<Object?> get props => [];
}

class LoadPosts extends PostsEvent {}

class FilterPosts extends PostsEvent {
  final String query;

  const FilterPosts(this.query);

  @override
  List<Object?> get props => [query];
} 