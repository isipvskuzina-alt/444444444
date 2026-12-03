import 'package:dio/dio.dart';

class Novik extends Interceptor {
  final String seal;

  Novik(this.seal);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers['X-Api-Key'] = seal;
    handler.next(options);
  }
}
