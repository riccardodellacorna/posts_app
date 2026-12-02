import 'package:go_router/go_router.dart';
import 'package:posts_app/di/service_locator.dart';
import 'package:posts_app/presentation/post_detail/post_detail_screen.dart';
import 'package:posts_app/presentation/post_detail/post_detail_view_model.dart';
import 'package:posts_app/presentation/posts/posts_screen.dart';
import 'package:posts_app/presentation/posts/posts_view_model.dart';
import 'package:provider/provider.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => ChangeNotifierProvider(
        create: (_) => getIt<PostsViewModel>(),
        child: const PostsScreen(),
      ),
    ),
    GoRoute(
      path: '/posts/:id',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return ChangeNotifierProvider(
          create: (_) => getIt<PostDetailViewModel>(param1: id),
          child: const PostDetailScreen(),
        );
      },
    ),
  ],
);
