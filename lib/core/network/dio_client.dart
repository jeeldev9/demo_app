import 'package:demo_app/core/constants/api_enpoints.dart';
import 'package:demo_app/core/constants/pref_constant.dart';
import 'package:demo_app/core/network/interceptors/auth_interceptor.dart';
import 'package:demo_app/core/network/interceptors/error_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get_storage/get_storage.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioClient {
  late final Dio dio;

  DioClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    final token = GetStorage().read(PrefConstant.token);
    // Add interceptors
    dio.interceptors.addAll([AuthInterceptor(token), ErrorInterceptor()]);

    if (kDebugMode) {
      dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          responseHeader: false,
          error: true,
          compact: true,
        ),
      );
    }
  }
}
