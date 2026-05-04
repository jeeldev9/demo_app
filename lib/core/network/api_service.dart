import 'package:demo_app/core/network/dio_client.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

enum HttpMethod { get, post, put, patch, delete }

class ApiService {
  static final ApiService instance = ApiService._();
  ApiService._();

  final Dio _dio = Get.find<DioClient>().dio;

  Future<T> request<T>({
    required String path,
    required HttpMethod method,
    Map<String, dynamic>? queryParameters,
    dynamic data,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final options = Options(method: _mapMethod(method), headers: headers);

      final response = await _dio.request(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );

      return response.data;
    } on DioException catch (e) {
      debugPrint(e.toString());
      // Rethrow as DioException — the ErrorInterceptor's Completer resolves
      // the handler. Converting to a plain Exception here would break that flow.
      rethrow;
    } catch (e) {
      throw Exception("Unexpected error: $e");
    }
  }

  String _mapMethod(HttpMethod method) {
    switch (method) {
      case HttpMethod.get:
        return 'GET';
      case HttpMethod.post:
        return 'POST';
      case HttpMethod.put:
        return 'PUT';
      case HttpMethod.patch:
        return 'PATCH';
      case HttpMethod.delete:
        return 'DELETE';
    }
  }
}
