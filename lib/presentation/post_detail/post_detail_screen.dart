import 'package:material_ui/material_ui.dart';
import 'package:posts_app/presentation/common/ui_state.dart';
import 'package:posts_app/presentation/post_detail/post_detail_view_model.dart';
import 'package:provider/provider.dart';

class PostDetailScreen extends StatelessWidget {
  const PostDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PostDetailViewModel>();
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Dettaglio')),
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
        Success(:final data) => SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(data.title, style: textTheme.headlineSmall),
              const SizedBox(height: 16),
              Text(data.body, style: textTheme.bodyLarge),
            ],
          ),
        ),
      },
    );
  }
}
