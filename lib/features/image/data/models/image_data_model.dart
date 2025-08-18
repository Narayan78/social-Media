import 'package:json_annotation/json_annotation.dart';
import 'package:social_media/features/image/domain/entities/pixabay_image_entity.dart';

part 'image_data_model.g.dart';

@JsonSerializable()
class ImageDataModel {
  final int id;
  final String largeImageURL;
  final int views;
  final int likes;
  final int comments;

  ImageDataModel({
    required this.id,
    required this.largeImageURL,
    required this.views,
    required this.likes,
    required this.comments,
  });

  factory ImageDataModel.fromJson(Map<String, dynamic> json) =>
      _$ImageDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$ImageDataModelToJson(this);

  ImageData toEntity() => ImageData(
    id: id,
    largeImageURL: largeImageURL,
    views: views,
    likes: likes,
    comments: comments,
  );

  static ImageDataModel fromEntity(ImageData entity) => ImageDataModel(
    id: entity.id,
    largeImageURL: entity.largeImageURL,
    views: entity.views,
    likes: entity.likes,
    comments: entity.comments,
  );
}
