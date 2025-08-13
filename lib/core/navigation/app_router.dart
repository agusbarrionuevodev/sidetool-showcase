import 'package:flutter/material.dart';
import 'package:pinapp/core/navigation/app_routes.dart';
import 'package:pinapp/features/posts/domain/entities/post_entity.dart';
import 'package:pinapp/features/home/screens/home_screen.dart';
import 'package:pinapp/features/posts/screens/posts_screen.dart';
import 'package:pinapp/features/posts/screens/post_detail_screen.dart';

Route<dynamic>? onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case AppRoutes.home:
      return MaterialPageRoute(builder: (_) => const HomeScreen());
    case AppRoutes.posts:
      return MaterialPageRoute(builder: (_) => const PostsScreen());
    case AppRoutes.postDetails:
      final post = settings.arguments as PostEntity;
      return MaterialPageRoute(builder: (_) => PostDetailScreen(post: post));
    default:
      return MaterialPageRoute(
        builder: (_) => const HomeScreen(),
      );
  }
}

