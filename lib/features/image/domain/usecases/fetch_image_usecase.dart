import 'package:social_media/features/image/domain/entities/pixabay_image_entity.dart';
import 'package:social_media/features/image/domain/repositories/fetch_image_repo.dart';

class FetchImagesUsecase {
  final FetchImageRepository fetchImageRepository;

  FetchImagesUsecase(this.fetchImageRepository);

  Future<PixabayImageEntity> call(String searchQuery) {
    return fetchImageRepository.fetchImages(searchQuery);
  }
}
