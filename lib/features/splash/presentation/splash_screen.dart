import 'package:demo_app/core/services/connectivity_service.dart';
import 'package:demo_app/core/utils/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Worker? _connectivityWorker;

  @override
  void initState() {
    super.initState();
    _navigateToNext();
  }

  void _navigateToNext() async {
    await Future.delayed(const Duration(seconds: 2));
    
    // Check internet connection before navigating
    final connectivityService = Get.find<ConnectivityService>();
    
    if (connectivityService.isOnline.value) {
      Get.offAllNamed(AppPages.homeScreen);
    } else {
      // If offline, wait until we come back online
      _connectivityWorker = ever(connectivityService.isOnline, (bool isOnline) {
        if (isOnline) {
          _connectivityWorker?.dispose();
          Get.offAllNamed(AppPages.homeScreen);
        }
      });
    }
  }

  @override
  void dispose() {
    _connectivityWorker?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Splash Screen')));
  }
}
