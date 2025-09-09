import 'package:advocate_dairy/src/view/login/model/login_model.dart';
import 'package:get_storage/get_storage.dart';

class AppSession {
  static GetStorage? sessionData;
  static var keyAccessToken = 'accessToken';
  static var keyRefreshToken = 'refreshToken';
  static var saveUserDetails = 'userDetails';
  static var getUserDetails = 'getDetails';

  static void init() {
    sessionData = GetStorage();
  }

  static String getToken() {
    return sessionData?.read(keyAccessToken) ?? "";
  }

  static void setToken(String accessToken) {
    sessionData?.write(keyAccessToken, accessToken);
  }

  static void setLoginData(LoginData user) {
    sessionData?.write(saveUserDetails, user.toJson());
  }

/*  static LoginData1? getLoginData1() {
    if (sessionData?.read(saveUserDetails) != null) {
      return LoginData1.fromJson(
          Map<String, dynamic>.from(sessionData?.read(saveUserDetails)));
    }
    return null;
  }*/

  static LoginData getLoginData(LoginData user) {
    final map = sessionData?.read(saveUserDetails);
    return LoginData.fromJson(map);
  }
}
