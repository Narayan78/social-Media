// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'image_data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ImageDataModel _$ImageDataModelFromJson(Map<String, dynamic> json) =>
    ImageDataModel(
      id: (json['id'] as num).toInt(),
      largeImageURL: json['largeImageURL'] as String,
      views: json['views'].toInt(),
      likes: (json['likes']).toInt(),
      comments: (json['comments']).toInt(),
    );

Map<String, dynamic> _$ImageDataModelToJson(ImageDataModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'largeImageURL': instance.largeImageURL,
      'views': instance.views,
      'likes': instance.likes,
      'comments': instance.comments,
    };
