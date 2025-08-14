import 'package:social_media/features/image/domain/repositories/fetch_image_repo.dart';

class FetchImagesUsecase {
  final FetchImageRepository fetchImageRepository;

  FetchImagesUsecase(this.fetchImageRepository);

  Future<String> call(String searchQuery) {
    return fetchImageRepository.fetchImages(searchQuery);
  }
}
