// Sealed UI state for presentation layer
// Replace enum-based requestState with these types progressively.

sealed class UiState<T> {
  const UiState();
}

class UiInitial<T> extends UiState<T> {
  const UiInitial();
}

class UiLoading<T> extends UiState<T> {
  const UiLoading();
}

class UiLoaded<T> extends UiState<T> {
  final T data;
  const UiLoaded(this.data);
}

class UiError<T> extends UiState<T> {
  final String message;
  const UiError(this.message);
}
