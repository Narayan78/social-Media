import 'package:social_media/features/post/domain/repositories/post_repository.dart';

class CreatePostUsecase {
  final PostRepository postRepository;

  CreatePostUsecase(this.postRepository);

  Future<void> call({required String title, required String body}) {
    return postRepository.createPost(title: title, body: body, userId: 1);
  }
}
