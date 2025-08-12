import 'package:social_media/features/post/domain/repositories/post_repository.dart';

class DeletePostUsecase {
  final PostRepository postRepository;

  DeletePostUsecase(this.postRepository);

  Future<void> call(String postId) async {
    await postRepository.deletePost(postId);
  }
}
