import 'package:social_media/features/post/domain/entities/post_entity.dart';
import 'package:social_media/features/post/domain/repositories/post_repository.dart';

class GetAllPostsUseCase {
  final PostRepository postRepository;

  GetAllPostsUseCase(this.postRepository);

  Future<List<PostEntity>> call() async {
    return await postRepository.getAllPosts();
  }
}
