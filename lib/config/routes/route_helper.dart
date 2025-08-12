import 'package:flutter/material.dart';
import 'package:social_media/config/routes/route_name.dart';
import 'package:social_media/core/widgets/error_screen.dart';
import 'package:social_media/features/post/presentation/screens/create_post_screen.dart';
import 'package:social_media/features/post/presentation/screens/show_post_screen.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteName.home:
        return MaterialPageRoute(builder: (_) => PostPage());

      case RouteName.createPostScreen:
        return MaterialPageRoute(builder: (_) => CreatePostScreen());

      default:
        return MaterialPageRoute(builder: (_) => ErrorScreen());
    }
  }
}
