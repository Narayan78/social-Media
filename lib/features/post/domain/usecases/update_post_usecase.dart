import 'package:social_media/features/post/domain/repositories/post_repository.dart';

class UpdatePostUsecase {
  final PostRepository postRepository;

  UpdatePostUsecase(this.postRepository);

  Future<void> call({
    required int postId,
    required int userId,
    required String title,
    required String body,
  }) async {
    await postRepository.updatePost(
      userId: userId,
      title: title,
      body: body,
      postId: postId,
    );
  }
}
