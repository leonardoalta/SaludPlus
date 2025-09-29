class Result<T> {
  final T? data;
  final String? error;

  const Result._({this.data, this.error});
  factory Result.ok(T data) => Result._(data: data);
  factory Result.fail(String message) => Result._(error: message);

  bool get isOk => error == null;
}
