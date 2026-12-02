import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:posts_app/data/repository/post_repository.dart';
import 'package:posts_app/presentation/post_detail/post_detail_view_model.dart';
import 'package:posts_app/presentation/posts/posts_view_model.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton<http.Client>(() => http.Client());
  getIt.registerLazySingleton<PostRepository>(
        () => PostRepository(getIt<http.Client>()),
  );

  getIt.registerFactory<PostsViewModel>(
        () => PostsViewModel(getIt<PostRepository>()),
  );

  // Factory con parametro: l'id del post viene passato al momento della richiesta
  getIt.registerFactoryParam<PostDetailViewModel, int, void>(
        (postId, _) => PostDetailViewModel(getIt<PostRepository>(), postId),
  );
}