import 'package:demo_app/core/network/dio_client.dart';
import 'package:demo_app/features/home/presentation/controller/home_controller.dart';
import 'package:get/get.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(DioClient(), permanent: true);
    Get.lazyPut(() => HomeController());
  }
}
