import 'package:json_annotation/json_annotation.dart';
import 'package:social_media/features/image/data/models/image_data_model.dart';
import 'package:social_media/features/image/domain/entities/pixabay_image_entity.dart';

part 'pixabay_image_model.g.dart';

@JsonSerializable()
class PixabayImageModel {
  final int total;
  final int totalHits;
  final List<ImageDataModel> hits;

  PixabayImageModel({
    required this.total,
    required this.totalHits,
    required this.hits,
  });

  factory PixabayImageModel.fromJson(Map<String, dynamic> json) =>
      _$PixabayImageModelFromJson(json);

  Map<String, dynamic> toJson() => _$PixabayImageModelToJson(this);

  PixabayImageEntity toEntity() => PixabayImageEntity(
    total: total,
    totalHits: totalHits,
    hits: hits.map((e) => e.toEntity()).toList(),
  );

  static PixabayImageModel fromEntity(PixabayImageEntity entity) =>
      PixabayImageModel(
        total: entity.total,
        totalHits: entity.totalHits,
        hits: entity.hits.map(ImageDataModel.fromEntity).toList(),
      );
}
