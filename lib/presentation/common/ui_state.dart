sealed class UiState<T> {}

class Loading<T> extends UiState<T> {}

class Success<T> extends UiState<T> {
  final T data;
  Success(this.data);
}

class Failure<T> extends UiState<T> {
  final String message;
  Failure(this.message);
}