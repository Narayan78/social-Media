// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pixabay_image_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PixabayImageModel _$PixabayImageModelFromJson(Map<String, dynamic> json) =>
    PixabayImageModel(
      total: (json['total'] as num).toInt(),
      totalHits: (json['totalHits'] as num).toInt(),
      hits:
          (json['hits'] as List<dynamic>)
              .map((e) => ImageDataModel.fromJson(e as Map<String, dynamic>))
              .toList(),
    );

Map<String, dynamic> _$PixabayImageModelToJson(PixabayImageModel instance) =>
    <String, dynamic>{
      'total': instance.total,
      'totalHits': instance.totalHits,
      'hits': instance.hits,
    };
