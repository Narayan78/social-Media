import 'package:get_it/get_it.dart';
import 'package:social_media/core/network/api_service.dart';
import 'package:social_media/features/image/data/repositories/image_impl.dart';
import 'package:social_media/features/image/domain/repositories/fetch_image_repo.dart';
import 'package:social_media/features/image/domain/usecases/fetch_image_usecase.dart';
import 'package:social_media/features/post/data/repositories/post_repository_impl.dart';
import 'package:social_media/features/post/domain/usecases/create_post_usecase.dart';
import 'package:social_media/features/post/domain/usecases/delete_post_usecase.dart';
import 'package:social_media/features/post/domain/usecases/get_comment_usecase.dart';
import 'package:social_media/features/post/domain/usecases/get_post_usecase.dart';
import 'package:social_media/features/post/domain/usecases/local_post_usecase.dart';
import 'package:social_media/features/post/domain/usecases/update_post_usecase.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  /// Api Service
  sl.registerLazySingleton<ApiService>(() => ApiService());

  // Repositories
  sl.registerLazySingleton<PostRepositoryImpl>(
    () => PostRepositoryImpl(apiService: sl<ApiService>()),
  );

  sl.registerLazySingleton<FetchImageRepository>(() => ImageImpl());

  // Use cases
  sl.registerLazySingleton<GetAllPostsUseCase>(
    () => GetAllPostsUseCase(sl<PostRepositoryImpl>()),
  );

  sl.registerLazySingleton<CreatePostUsecase>(
    () => CreatePostUsecase(sl<PostRepositoryImpl>()),
  );

  sl.registerLazySingleton<DeletePostUsecase>(
    () => DeletePostUsecase(sl<PostRepositoryImpl>()),
  );

  sl.registerLazySingleton<GetCommentUsecase>(
    () => GetCommentUsecase(sl<PostRepositoryImpl>()),
  );

  sl.registerLazySingleton<SavePostUsecase>(
    () => SavePostUsecase(sl<PostRepositoryImpl>()),
  );

  sl.registerLazySingleton<RetrievePostUsecase>(
    () => RetrievePostUsecase(sl<PostRepositoryImpl>()),
  );

  sl.registerLazySingleton<UpdatePostUsecase>(
    () => UpdatePostUsecase(sl<PostRepositoryImpl>()),
  );

  sl.registerLazySingleton<DeleteLocalPostUsecase>(
    () => DeleteLocalPostUsecase(sl<PostRepositoryImpl>()),
  );

  //
  // Dependency for Image Fetching
  //
  sl.registerLazySingleton<FetchImagesUsecase>(
    () => FetchImagesUsecase(sl<FetchImageRepository>()),
  );
}
