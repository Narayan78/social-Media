class PixabayImageEntity {
  final int total;
  final int totalHits;
  final List<ImageData> hits;

  PixabayImageEntity({
    required this.total,
    required this.totalHits,
    required this.hits,
  });
}

class ImageData {
  final int id;
  final String largeImageURL;
  final int views;
  final int likes;
  final int comments;

  ImageData({
    required this.id,
    required this.largeImageURL,
    required this.views,
    required this.likes,
    required this.comments,
  });
}
