import 'package:equatable/equatable.dart';
import 'package:social_media/features/image/domain/entities/pixabay_image_entity.dart';

abstract class PixabayImageState extends Equatable {
  const PixabayImageState();

  @override
  List<Object?> get props => [];
}

class PixaBayImageInitial extends PixabayImageState {}

class PixabayImageLoading extends PixabayImageState {}

class PixabayImageLoaded extends PixabayImageState {
  final PixabayImageEntity imageData;

  const PixabayImageLoaded({required this.imageData});

  @override
  List<Object?> get props => [imageData];
}

class PixabayImageError extends PixabayImageState {
  final String message;

  const PixabayImageError({required this.message});

  @override
  List<Object?> get props => [message];
}
