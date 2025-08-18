import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_media/config/dependency_injection/dependency_injection.dart';
import 'package:social_media/features/image/domain/usecases/fetch_image_usecase.dart';
import 'package:social_media/features/image/presentation/bloc/pixabay_image_state.dart';

class PixabayImageCubit extends Cubit<PixabayImageState> {
  final FetchImagesUsecase fetchCommentsUsecase = sl<FetchImagesUsecase>();

  PixabayImageCubit() : super(PixaBayImageInitial());

  Future<void> fetchImages(String query) async {

    debugPrint('Fetching images for query: $query');

  
    try {
      emit(PixabayImageLoading());
      final data = await fetchCommentsUsecase(query);
      emit(PixabayImageLoaded(imageData: data));
    } catch (e) {
      emit(PixabayImageError(message: 'Failed to load comments: $e'));
    }
  }
}
