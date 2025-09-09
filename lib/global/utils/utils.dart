import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sizer/sizer.dart';

import '../constants/resource/resources.dart';
import 'logger.dart';

class Utils {
  static Future<bool> checkInternetConnection() async {
    logPrint('Check for Internet connectivity...');
    final List<ConnectivityResult> connectivityResult =
        await (Connectivity().checkConnectivity());

    if (connectivityResult.contains(ConnectivityResult.none)) {
      logPrint('No Internet Connection Mobile or Wi-Fi');
      commonToast(message: R.strings.internetConnectionCheckMsg);
      return false;
    } else if (connectivityResult.contains(ConnectivityResult.mobile) ||
        connectivityResult.contains(ConnectivityResult.wifi) ||
        connectivityResult.contains(ConnectivityResult.ethernet) ||
        connectivityResult.contains(ConnectivityResult.other)) {
      return true;
    }
    return false;
  }

  static void commonToast({required String message}) {
    Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        fontSize: 14.sp,
        backgroundColor: R.colors.black54,
        textColor: R.colors.white);
  }
}

/*
class Utils {
  static Future<bool> checkInternetConnection() async {
    logPrint("Check for Internet connectivity...");

    final List<ConnectivityResult> connectivityResult =
        await (Connectivity().checkConnectivity());

    commonToast(message: R.strings.internetConnectionCheckMsg);

    if (connectivityResult.contains(ConnectivityResult.none)) {
      logPrint("No Internet Connection Mobile or Wi-Fi");
      return false;
    } else if (connectivityResult.contains(ConnectivityResult.mobile) ||
        connectivityResult.contains(ConnectivityResult.wifi) ||
        connectivityResult.contains(ConnectivityResult.ethernet) ||
        connectivityResult.contains(ConnectivityResult.other)) {
      return true;
    }
    return false;
  }

  static void commonToast({required String message}) {
    Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        fontSize: 14.sp,
        backgroundColor: R.colors.black54,
        textColor: R.colors.white);
  }
}
*/
