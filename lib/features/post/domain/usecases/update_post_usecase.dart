import 'package:social_media/features/post/domain/repositories/post_repository.dart';

class UpdatePostUsecase {
  final PostRepository postRepository;

  UpdatePostUsecase(this.postRepository);

  Future<void> call({
    required String userId,
    required String title,
    required String body,
    // String? imageUrl,
  }) async {
    await postRepository.updatePost(
      postId: userId,
      title: title,
      body: body,
      // imageUrl: imageUrl,
    );
  }
}
