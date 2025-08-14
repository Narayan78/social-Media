import 'package:social_media/features/post/domain/entities/comment_entity.dart';
import 'package:social_media/features/post/domain/entities/post_entity.dart';

abstract class PostRepository {
  Future<List<PostEntity>> getAllPosts();

  // Future<List<PostEntity>> getPostsByUserId(String userId);

  // Future<PostEntity?> getPostById(String postId);

  Future<void> createPost({
    required String title,
    required String body,
    required int userId,
  });

  Future<void> updatePost({
    required int postId,
    required String title,
    required String body,
    required int userId,
  });

  Future<void> savePost(List<PostEntity> post);

  Future<void> deletePost(String postId);

  Future<void> deleteLocalPost(int postId);

  // needs to be implemented
  Future<List<PostEntity>> getSavedPosts();

  Future<List<CommentEntity>> getCommentsByPostId(String postId);
}
