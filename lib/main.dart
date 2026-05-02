import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:demo_app/core/constants/app_theme.dart';
import 'package:demo_app/core/di/app_bindings.dart';
import 'package:demo_app/core/utils/app_pages.dart';
import 'package:demo_app/features/splash/presentation/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  late StreamSubscription<List<ConnectivityResult>> _connectivitySubscription;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _connectivitySubscription = Connectivity().onConnectivityChanged.listen(
      _updateConnectionStatus,
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    _connectivitySubscription.cancel();
    super.dispose();
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      initialBinding: AppBindings(),
      theme: AppTheme.lightTheme,
      getPages: AppPages.pages,
      home: const SplashScreen(),
    );
  }

  void _updateConnectionStatus(List<ConnectivityResult> result) async {
    if (result[0] == ConnectivityResult.none) {
      if (Get.currentRoute != AppPages.noInternetScreen) {
        Get.toNamed(AppPages.noInternetScreen);
      }
    } else {
      if (Get.currentRoute == AppPages.noInternetScreen) {
        Get.close(1);
      }
    }
  }
}
