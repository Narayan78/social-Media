import 'package:social_media/features/post/domain/entities/comment_entity.dart';
import 'package:social_media/features/post/domain/repositories/post_repository.dart';

class GetCommentUsecase {
  final PostRepository postRepository;

  GetCommentUsecase(this.postRepository);

  Future<List<CommentEntity>> call(String postId) async {
    return await postRepository.getCommentsByPostId(postId);
  }
}
