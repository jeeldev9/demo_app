import 'package:demo_app/core/constants/api_enpoints.dart';
import 'package:demo_app/core/network/api_service.dart';

class HomeRepostitory {
  HomeRepostitory._();
  static Future<void> getHomeData() async {
    try {
      final res = await ApiService.instance.request(
        path: ApiConstants.home,
        method: HttpMethod.get,
      );
    } catch (e) {
      rethrow;
    }
  }
}
