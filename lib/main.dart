import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_media/config/dependency_injection/dependency_injection.dart';
import 'package:social_media/config/routes/route_helper.dart';
import 'package:social_media/config/routes/route_name.dart';
import 'package:social_media/features/image/presentation/bloc/pixabay_image_cubit.dart';
import 'package:social_media/features/index/bloc/index_cubit.dart';
import 'package:social_media/features/post/presentation/bloc/comment_cubit.dart';
import 'package:social_media/features/post/presentation/bloc/post_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize dependencies
  await initDependencies();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => PostCubit()..fetchPosts()),
        BlocProvider(create: (_) => IndexCubit()),
        BlocProvider(create: (_) => CommentCubit()),
        BlocProvider(create: (_) => PixabayImageCubit()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,

        title: 'Social Media App',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        initialRoute: RouteName.indexScreen,
        onGenerateRoute: RouteGenerator.generateRoute,
      ),
    );
  }
}
