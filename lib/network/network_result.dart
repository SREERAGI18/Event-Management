class NetworkResult<T> {
  final T? data;
  final String? errorMessage;

  NetworkResult.success(this.data) : errorMessage = null;
  NetworkResult.error(this.errorMessage) : data = null;

  bool get isSuccess => data != null;
}
