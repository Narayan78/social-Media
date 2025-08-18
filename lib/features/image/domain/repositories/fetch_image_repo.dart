import 'package:social_media/features/image/domain/entities/pixabay_image_entity.dart';

abstract class FetchImageRepository {
  Future<PixabayImageEntity> fetchImages(String searchQuery);
}
