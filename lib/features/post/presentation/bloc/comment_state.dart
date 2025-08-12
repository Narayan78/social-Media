import 'package:equatable/equatable.dart';
import 'package:social_media/features/post/domain/entities/comment_entity.dart';

///  --------------------------------- ///
///                                    ///
///        comment fetching States     ///
///                                    ///
///  ----------------------------------///

abstract class CommentState extends Equatable {
  const CommentState();

  @override
  List<Object?> get props => [];
}

class CommentInitial extends CommentState {}

class CommentLoading extends CommentState {}

class CommentLoaded extends CommentState {
  final List<CommentEntity> comments;

  const CommentLoaded({required this.comments});

  @override
  List<Object?> get props => [comments];
}

class CommentError extends CommentState {
  final String message;

  const CommentError({required this.message});

  @override
  List<Object?> get props => [message];
}
