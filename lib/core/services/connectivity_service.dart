import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';

class ConnectivityService extends GetxService {
  Rx<bool> isOnline = false.obs;

  Future<ConnectivityService> init() async {
    await _checkInitialStatus();
    _listenToConnection();
    return this;
  }

  Future<void> _checkInitialStatus() async {
    final result = await Connectivity().checkConnectivity();
    _updateStatus(result);
  }

  void _listenToConnection() {
    Connectivity().onConnectivityChanged.listen((event) {
      _updateStatus(event);
    });
  }

  void _updateStatus(List<ConnectivityResult> results) {
    if (results.contains(ConnectivityResult.none)) {
      isOnline.value = false;
    } else {
      isOnline.value = true;
    }
  }
}
