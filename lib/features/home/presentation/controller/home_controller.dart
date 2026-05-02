import 'package:demo_app/features/home/data/repositories/home_repostitory.dart';
import 'package:get/state_manager.dart';

class HomeController extends GetxController {
  final RxBool _isLoading = false.obs;
  bool get isLoading => _isLoading.value;

  @override
  void onInit() {
    super.onInit();
    getHomeData();
  }

  Future<void> getHomeData() async {
    try {
      _isLoading.value = true;
      final response = await HomeRepostitory.getHomeData();
    } catch (e) {
      // TODO: handle error
    } finally {
      _isLoading.value = false;
    }
  }
}
