import 'dart:async';
import 'package:demo_app/core/constants/app_theme.dart';
import 'package:demo_app/core/di/app_bindings.dart';
import 'package:demo_app/core/services/connectivity_service.dart';
import 'package:demo_app/core/shared/screens/no_internet_screen.dart';
import 'package:demo_app/core/utils/app_pages.dart';
import 'package:demo_app/features/splash/presentation/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  await Get.putAsync(() => ConnectivityService().init());

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      initialBinding: AppBindings(),
      theme: AppTheme.lightTheme,
      getPages: AppPages.pages,
      builder: (context, child) {
        return Stack(
          children: [
            child!,
            Obx(() {
              final isOnline = Get.find<ConnectivityService>().isOnline.value;
              return isOnline ? SizedBox.shrink() : NoInternetScreen();
            }),
          ],
        );
      },
      home: const SplashScreen(),
    );
  }
}
