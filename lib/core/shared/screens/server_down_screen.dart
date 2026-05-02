import 'dart:async';

import 'package:demo_app/core/network/dio_client.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Response;

class ServerDownScreen extends StatefulWidget {
  const ServerDownScreen({super.key});

  @override
  State<ServerDownScreen> createState() => _ServerDownScreenState();
}

class _ServerDownScreenState extends State<ServerDownScreen> {
  // Set synchronously (before any await) so rapid taps are blocked immediately.
  bool _isLoading = false;

  late final RequestOptions _requestOptions;
  late final Completer<Response> _completer;

  @override
  void initState() {
    super.initState();
    final args = Get.arguments as Map<String, dynamic>;
    _requestOptions = args['requestOptions'] as RequestOptions;
    _completer = args['completer'] as Completer<Response>;
  }

  Future<void> _retry() async {
    // Synchronous guard — set BEFORE any await so double-taps are blocked
    // even if setState hasn't rebuilt yet.
    if (_isLoading || _completer.isCompleted) return;
    _isLoading = true;
    setState(() {});

    try {
      final dio = Get.find<DioClient>().dio;
      final response = await dio.fetch(_requestOptions);

      // Complete the completer → interceptor calls handler.resolve(response)
      // → original API call gets the success response transparently.
      if (!_completer.isCompleted) {
        _completer.complete(response);
      }

      // Dismiss this screen; the original caller receives the response.
      if (mounted) Get.back();
    } on DioException catch (_) {
      // Server still down — keep screen open so user can try again.
      // Do NOT touch _completer here; it stays pending for the next attempt.
      if (mounted) {
        Get.snackbar(
          'Server Still Down',
          'The server is not responding. Please try again later.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
          margin: const EdgeInsets.all(12),
        );
      }
    } finally {
      _isLoading = false;
      if (mounted) setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.cloud_off, size: 100),
            const SizedBox(height: 12),
            const Text(
              'Server Down',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Please try again later'),
            const SizedBox(height: 24),
            _isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: _retry,
                    child: const Text('Try Again'),
                  ),
          ],
        ),
      ),
    );
  }
}
