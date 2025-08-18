import 'package:flutter/material.dart';
import 'package:social_media/config/routes/route_name.dart';
import 'package:social_media/core/widgets/error_screen.dart';
import 'package:social_media/features/index/screen/index_screen.dart';
import 'package:social_media/features/post/presentation/screens/create_post_screen.dart';
import 'package:social_media/features/post/presentation/screens/show_post_screen.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteName.indexScreen:
        return MaterialPageRoute(builder: (_) => IndexScreen());

      case RouteName.home:
        return MaterialPageRoute(builder: (_) => PostPage());

      case RouteName.createPostScreen:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder:
              (_) => CreatePostScreen(
                isEdit: args?['isEdit'] ?? false,
                post: args?['post'],
              ),
        );

      default:
        return MaterialPageRoute(builder: (_) => ErrorScreen());
    }
  }
}
