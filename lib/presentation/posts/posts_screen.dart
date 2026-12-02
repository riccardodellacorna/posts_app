import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:posts_app/presentation/common/ui_state.dart';
import 'package:posts_app/presentation/posts/component/post_card.dart';
import 'package:posts_app/presentation/posts/posts_view_model.dart';
import 'package:provider/provider.dart';

class PostsScreen extends StatelessWidget {
  const PostsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PostsViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Posts')),
      body: switch (vm.state) {
        Loading() => const Center(child: CircularProgressIndicator()),
        Failure(:final message) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(message),
              const SizedBox(height: 12),
              ElevatedButton(
                  onPressed: vm.load, child: const Text('Riprova')),
            ],
          ),
        ),
        Success(:final data) => ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: data.length,
          itemBuilder: (context, i) {
            final post = data[i];
            // Lo spazio tra le card lo decide la schermata, non la card
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: PostCard(
                title: post.title,
                description: post.body,
                onTap: () => context.push('/posts/${post.id}'),
              ),
            );
          },
        ),
      },
    );
  }
}
