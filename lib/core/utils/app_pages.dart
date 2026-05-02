import 'package:demo_app/core/shared/screens/no_internet_screen.dart';
import 'package:demo_app/core/shared/screens/server_down_screen.dart';
import 'package:demo_app/features/home/presentation/screens/home_screen.dart';
import 'package:demo_app/features/splash/presentation/splash_screen.dart';
import 'package:get/get.dart';

class AppPages {
  static const String splashScreen = '/';
  static const String homeScreen = '/home';
  static const String noInternetScreen = '/no_internet';
  static const String serverDownScreen = '/server_down';

  static List<GetPage> pages = [
    GetPage(name: splashScreen, page: () => const SplashScreen()),
    GetPage(name: homeScreen, page: () => const HomeScreen()),
    GetPage(name: noInternetScreen, page: () => const NoInternetScreen()),
    GetPage(name: serverDownScreen, page: () => const ServerDownScreen()),
  ];
}
