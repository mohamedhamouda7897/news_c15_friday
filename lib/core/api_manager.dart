import 'package:dio/dio.dart';
import 'package:news_c15_friday/core/key_interceptor.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';

class ApiManager {
  late Dio dio;

  ApiManager() {
    dio = Dio(BaseOptions(baseUrl: "https://newsapi.org"))
      ..interceptors.add(AuthInterceptor());
      // ..interceptors.add(
      //   TalkerDioLogger(
      //     settings: const TalkerDioLoggerSettings(
      //       printRequestData: true,
      //       printResponseData: true,
      //       printRequestHeaders: true,
      //     ),
      //   ),
      // );
  }

  postApi() {}

  Future<Response> getApi(String endPoint, {Map<String, dynamic>? params}) {
    return dio.get(endPoint, queryParameters: params);
  }
}
