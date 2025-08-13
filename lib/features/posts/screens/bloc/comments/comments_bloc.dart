import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pinapp/features/posts/domain/usecases/get_comments.dart';
import 'comments_event.dart';
import 'comments_state.dart';

class CommentsBloc extends Bloc<CommentsEvent, CommentsState> {
  final GetCommentsUseCase _getComments;

  CommentsBloc(this._getComments) : super(CommentsInitial()) {
    on<LoadComments>(_onLoadComments);
  }

  Future<void> _onLoadComments(LoadComments event, Emitter<CommentsState> emit) async {
    emit(CommentsLoading());
    
    try {
      final comments = await _getComments(event.postId);
      emit(CommentsLoaded(
        comments: comments,
        postId: event.postId,
      ));
    } catch (e) {
      emit(CommentsError(e.toString(), event.postId));
    }
  }


} 