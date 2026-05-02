import 'dart:async';

import 'package:demo_app/core/utils/app_pages.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart' hide Response;

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final bool isServerDown =
        err.response?.statusCode == 500 ||
        err.response?.statusCode == 502 ||
        err.response?.statusCode == 503 ||
        err.response?.statusCode == 504;

    if (isServerDown) {
      if (Get.currentRoute != AppPages.serverDownScreen) {
        // Create a Completer that OWNS the handler.
        // This pauses Dio's pipeline until the screen resolves or gives up.
        final completer = Completer<Response>();

        Get.toNamed(
          AppPages.serverDownScreen,
          arguments: {
            'requestOptions': err.requestOptions,
            'completer': completer,
          },
        );

        // When the screen resolves (retry success) → resume Dio with the response.
        // When the screen rejects (user gave up) → propagate the original error.
        completer.future
            .then((response) => handler.resolve(response))
            .catchError((_) => handler.next(err));
      } else {
        // The retry itself also got a server error — complete the existing
        // completer with an error so the screen's catch block fires.
        handler.next(err);
      }
      return;
    }

    switch (err.type) {
      case DioExceptionType.connectionTimeout:
        handler.reject(
          DioException(
            requestOptions: err.requestOptions,
            error: 'Connection timed out. Please check your network.',
            type: err.type,
          ),
        );
      case DioExceptionType.receiveTimeout:
        handler.reject(
          DioException(
            requestOptions: err.requestOptions,
            error: 'Server took too long to respond. Please try again.',
            type: err.type,
          ),
        );
      case DioExceptionType.sendTimeout:
        handler.reject(
          DioException(
            requestOptions: err.requestOptions,
            error: 'Request timed out while sending. Please try again.',
            type: err.type,
          ),
        );
      case DioExceptionType.badResponse:
        handler.reject(
          DioException(
            requestOptions: err.requestOptions,
            response: err.response,
            error:
                err.response?.data?['message'] ??
                'An unexpected error occurred.',
            type: err.type,
          ),
        );
      case DioExceptionType.cancel:
        handler.reject(
          DioException(
            requestOptions: err.requestOptions,
            error: 'Request was cancelled.',
            type: err.type,
          ),
        );
      default:
        handler.next(err);
    }
  }
}
