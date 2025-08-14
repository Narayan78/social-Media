import 'dart:math';

import 'package:equatable/equatable.dart';
import 'package:social_media/features/post/domain/entities/post_entity.dart';

abstract class PostState extends Equatable {
  const PostState();

  @override
  List<Object?> get props => [];
}

class PostIninitial extends PostState {}

/// For loading state when fetching posts
class PostLoading extends PostState {}

/// For state when a post is being created
class PostLoaded extends PostState {
  final List<PostEntity> posts;
  int currentPage;
  final bool isFromLocalStorage;

  PostLoaded({
    required this.posts,
    this.currentPage = 0,
    this.isFromLocalStorage = false,
  });

  @override
  List<Object?> get props => [posts];
}

///  --------------------------------- ///
///                                    ///
///        Post Fetching States        ///
///                                    ///
///  ----------------------------------///

/// For state when error occurs while fetching posts
class PostError extends PostState {
  final String message;

  const PostError({required this.message});

  @override
  List<Object?> get props => [message];
}

/// for state when a post is being created
class PostCreating extends PostState {}

/// For state when a post is successfully created
class PostCreated extends PostState {}

///  --------------------------------- ///
///                                    ///
///        Post Deleting States        ///
///                                    ///
///  ----------------------------------///

/// For state when a post is being deleted
class PostDeleting extends PostState {}

/// For state when a post is successfully deleted
class PostDeleted extends PostState {
  final String postId;

  const PostDeleted({required this.postId});

  @override
  List<Object?> get props => [postId];
}
