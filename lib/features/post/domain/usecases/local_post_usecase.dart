import 'package:social_media/features/post/domain/entities/post_entity.dart';
import 'package:social_media/features/post/domain/repositories/post_repository.dart';

class SavePostUsecase {
  final PostRepository postRepository;

  SavePostUsecase(this.postRepository);

  Future<void> call(List<PostEntity> posts) async {
    await postRepository.savePost(posts);
  }
}

class RetrievePostUsecase {
  final PostRepository postRepository;

  RetrievePostUsecase(this.postRepository);

  Future<List<PostEntity>> call() async {
    return await postRepository.getSavedPosts();
  }
}

class DeleteLocalPostUsecase {
  final PostRepository postRepository;

  DeleteLocalPostUsecase(this.postRepository);

  Future<void> call(int postId) async {
    await postRepository.deleteLocalPost(postId);
  }
}
