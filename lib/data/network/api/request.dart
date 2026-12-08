enum RequestType { get, post, put , delete }

class ApiRequest<T> {
  RequestType type;
  String path;
  dynamic data; // <-- Change this to dynamic
  Map<String, dynamic>? queryParameters;
  dynamic Function(dynamic response)? responseParser;
  Map<String, dynamic>? headers;
  bool useFormData;

  ApiRequest(
      this.type,
      this.path, {
        this.data,
        this.queryParameters,
        this.responseParser,
        this.useFormData = false,
        this.headers,
      });
}
