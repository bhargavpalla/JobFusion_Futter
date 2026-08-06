/// Simple success/failure wrapper for repository and use-case calls.
class OperationResult<T> {
  const OperationResult._({this.data, this.errorMessage});

  const OperationResult.success(T value)
      : this._(data: value, errorMessage: null);

  const OperationResult.failure(String message)
      : this._(data: null, errorMessage: message);

  final T? data;
  final String? errorMessage;

  bool get isSuccess => errorMessage == null;
}
