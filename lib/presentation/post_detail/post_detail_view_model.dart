import 'package:posts_app/data/model/post.dart';
import 'package:posts_app/data/repository/post_repository.dart';
import 'package:posts_app/presentation/common/base_view_model.dart';
import 'package:posts_app/presentation/common/ui_state.dart';

class PostDetailViewModel extends BaseViewModel {
  final PostRepository _repo;
  final int _postId;
  UiState<Post> _state = Loading();
  UiState<Post> get state => _state;

  PostDetailViewModel(this._repo, this._postId) {
    load();
  }

  Future<void> load() async {
    _state = Loading();
    notifyListeners();
    try {
      _state = Success(await _repo.fetchPost(_postId));
    } catch (e) {
      _state = Failure(e.toString());
    }
    notifyListeners();
  }
}
