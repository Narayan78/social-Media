import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/widgets.dart';

Future<bool> checkConnectivity() async {
  final List<ConnectivityResult> connectivityResult =
      await Connectivity().checkConnectivity();
  if (connectivityResult.contains(ConnectivityResult.mobile) ||
      connectivityResult.contains(ConnectivityResult.wifi)) {
    debugPrint('Internet connection is available');
    return true;
  } else {
    debugPrint("Internet Connection is not available");
    return false;
  }
}
