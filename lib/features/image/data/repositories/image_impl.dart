import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:social_media/config/constants/app_constants.dart';
import 'package:social_media/features/image/data/models/pixabay_image_model.dart';
import 'package:social_media/features/image/domain/entities/pixabay_image_entity.dart';
import 'package:social_media/features/image/domain/repositories/fetch_image_repo.dart';

class ImageImpl extends FetchImageRepository {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: AppConstants.pixabayBaseUrl,
      connectTimeout: AppConstants.connectTimeout,
      receiveTimeout: AppConstants.receiveTimeout,
      headers: {'Content-Type': 'application/json'},
    ),
  );

  ImageImpl();

  @override
  Future<PixabayImageEntity> fetchImages(String searchQuery) async {
    try {
      final imageAPiResponse = await _dio.get(
        'https://pixabay.com/api/',
        queryParameters: {
          'key': '51782447-d09cec6e1ae7683a4f8a047c5',
          'q': searchQuery,
          'per_page': 200,
        },
      );
      debugPrint('Image API Response: $imageAPiResponse}');
      final data = imageAPiResponse.data;
      debugPrint('Image API Response: $data');
      return PixabayImageModel.fromJson(data).toEntity();
    } catch (e) {
      throw Exception('Failed to fetch images: $e');
    }
  }
}
