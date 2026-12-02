import 'package:posts_app/data/model/post.dart';
import 'package:posts_app/data/repository/post_repository.dart';
import 'package:posts_app/presentation/common/base_view_model.dart';
import 'package:posts_app/presentation/common/ui_state.dart';

class PostsViewModel extends BaseViewModel {
  final PostRepository _repo;
  UiState<List<Post>> _state = Loading();
  UiState<List<Post>> get state => _state;

  PostsViewModel(this._repo) {
    load();
  }

  Future<void> load() async {
    _state = Loading();
    notifyListeners();
    try {
      _state = Success(await _repo.fetchPosts());
    } catch (e) {
      _state = Failure(e.toString());
    }
    notifyListeners();
  }
}
