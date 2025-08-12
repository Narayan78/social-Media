import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_media/config/dependency_injection/dependency_injection.dart';
import 'package:social_media/features/post/domain/entities/comment_entity.dart';
import 'package:social_media/features/post/domain/usecases/get_comment_usecase.dart';
import 'package:social_media/features/post/presentation/bloc/comment_state.dart';

class CommentCubit extends Cubit<CommentState> {
  final GetCommentUsecase getCommentUsecase = sl<GetCommentUsecase>();

  CommentCubit() : super(CommentInitial());

  Future<List<CommentEntity>> fetchCommentsByPostId(String postId) async {
    try {
      emit(CommentLoading());
      final comments = await getCommentUsecase.call(postId);
      emit(CommentLoaded(comments: comments));
      return comments;
    } catch (e) {
      emit(CommentError(message: 'Failed to load comments: $e'));
      return [];
    }
  }
}
