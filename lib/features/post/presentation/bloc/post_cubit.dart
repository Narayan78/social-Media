import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_media/config/dependency_injection/dependency_injection.dart';
import 'package:social_media/core/utils/network_connectivity.dart';
import 'package:social_media/features/post/domain/entities/post_entity.dart';
import 'package:social_media/features/post/domain/usecases/create_post_usecase.dart';
import 'package:social_media/features/post/domain/usecases/delete_post_usecase.dart';
import 'package:social_media/features/post/domain/usecases/get_comment_usecase.dart';
import 'package:social_media/features/post/domain/usecases/get_post_usecase.dart';
import 'package:social_media/features/post/domain/usecases/local_post_usecase.dart';
import 'package:social_media/features/post/domain/usecases/update_post_usecase.dart';
import 'package:social_media/features/post/presentation/bloc/post_state.dart';

class PostCubit extends Cubit<PostState> {
  final GetAllPostsUseCase getAllPostsUseCase = sl<GetAllPostsUseCase>();
  final CreatePostUsecase createPostUsecase = sl<CreatePostUsecase>();
  final DeletePostUsecase deletePostUsecase = sl<DeletePostUsecase>();
  final GetCommentUsecase getCommentUsecase = sl<GetCommentUsecase>();
  final SavePostUsecase savePostUsecase = sl<SavePostUsecase>();
  final RetrievePostUsecase retrievePostUsecase = sl<RetrievePostUsecase>();
  final UpdatePostUsecase updatePostUsecase = sl<UpdatePostUsecase>();
  final DeleteLocalPostUsecase deleteLocalPostUsecase =
      sl<DeleteLocalPostUsecase>();

  PostCubit() : super(PostIninitial());

  Future<void> fetchPosts() async {
    emit(PostLoading());
    final isConnected = await checkConnectivity();
    try {
      if (isConnected) {
        final posts = await getAllPostsUseCase();
        emit(PostLoaded(posts: posts, currentPage: 0));
      } else {
        final postsData = await retrievePostUsecase.call();
        if (postsData.isNotEmpty) {
          emit(
            PostLoaded(
              posts: postsData,
              currentPage: 0,
              isFromLocalStorage: true,
            ),
          );
        } else {
          emit(PostError(message: 'No posts available'));
        }
      }
    } catch (e) {
      emit(PostError(message: 'Failed to load posts: $e'));
    }
  }

  void fetchNextPage(int index) async {
    try {
      emit(PostLoading());
      final posts = await getAllPostsUseCase();
      emit(PostLoaded(posts: posts, currentPage: index));
    } catch (e) {
      emit(PostError(message: 'Failed to load next page: $e'));
    }
  }

  void fetchPreviousPage(int index) async {
    try {
      emit(PostLoading());
      final posts = await getAllPostsUseCase();
      emit(PostLoaded(posts: posts, currentPage: index));
    } catch (e) {
      emit(PostError(message: 'Failed to load previous page: $e'));
    }
  }

  void resetPosts() {
    emit(PostIninitial());
  }

  Future<void> createPost({required String title, required String body}) async {
    try {
      emit(PostCreating());
      await createPostUsecase.call(title: title, body: body);
      emit(PostCreated());
      fetchPosts();
    } catch (e) {
      emit(PostError(message: 'Failed to create post: $e'));
    }
  }

  Future<void> editPost({
    required int postId,
    required int userId,
    required String title,
    required String body,
  }) async {
    try {
      emit(PostCreating());
      await updatePostUsecase.call(
        postId: postId,
        userId: userId,
        title: title,
        body: body,
      );
      emit(PostCreated());
      fetchPosts();
    } catch (e) {
      emit(PostError(message: 'Failed to edit post: $e'));
    }
  }

  Future<void> deletePost(String postId) async {
    try {
      emit(PostDeleting());
      await deletePostUsecase.call(postId);
      await deleteLocalPostUsecase.call(int.parse(postId));
      emit(PostDeleted(postId: postId));
      fetchPosts();
    } catch (e) {
      emit(PostError(message: 'Failed to delete post: $e'));
    }
  }

  void savePostOffLine(List<PostEntity> post) {
    try {
      savePostUsecase.call(post);
    } catch (e) {
      debugPrint('Failed to save post offline: $e');
    }
  }
}
