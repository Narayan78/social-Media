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
  final String id;
  final String pageURL;
  final String type;
  final String tags;
  final int likes;
  final int views;
  final int comments;
  final int downloads;
  final int userId;
  final String user;
  final String userImageURL;
  final String previewURL;
  final int previewWidth;
  final int previewHeight;
  final String webformatURL;
  final int webformatWidth;
  final int webformatHeight;
  final String largeImageURL;
  final int imageWidth;
  final int imageHeight;

  ImageData({
    required this.id,
    required this.pageURL,
    required this.type,
    required this.tags,
    required this.likes,
    required this.views,
    required this.comments,
    required this.downloads,
    required this.userId,
    required this.user,
    required this.userImageURL,
    required this.previewURL,
    required this.previewWidth,
    required this.previewHeight,
    required this.webformatURL,
    required this.webformatWidth,
    required this.webformatHeight,
    required this.largeImageURL,
    required this.imageWidth,
    required this.imageHeight,
  });
}
