class HttpResponse<T> {
  final T? data;
  final int? statusCode;
  final String? statusMessage;

  const HttpResponse({
    required this.data,
    this.statusCode,
    this.statusMessage,
  });
}
