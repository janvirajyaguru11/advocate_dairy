import 'dart:convert';
/// message : "Success"
/// setting_info : {"android_version":0,"ios_version":0}
/// data : {"id":2,"name":"MNS Technologies","mobile":"9876543210","login_id":"","user_type":3,"user_type_name":"non-emplyee","email":"info@mnstechnologies.com","is_active":"Yes","image_path":"http://192.168.1.110:1234/uploads/user/2/689089f25ee60.png","access_token":"eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiI1IiwianRpIjoiOTExMjMzNWQwMzZlZjZmYmI1OWE4OTUyNmQ4NzA3YmE3NTJmYThiYTI3MGU3YTE0Y2Y1ZDA4YTE4NDc4NjY1OGY5MzIzODI4ODJkOTlmZTAiLCJpYXQiOjE3NTY3ODYyMTguMjI0MTUyLCJuYmYiOjE3NTY3ODYyMTguMjI0MTU0LCJleHAiOjE3ODgzMjIyMTguMjA4MjI5LCJzdWIiOiIyIiwic2NvcGVzIjpbXX0.bynBNIgG78MwpLx_F3H3jptRzc5nTV4OYhtxd2W8WarXjpMOhK9BeE2CRl-COrPMvZmMSEJRmU-9m4hjVySaFUhkfedbHfVJdr0oUOyKnaiVM1qzS0OusvLq31Uq3Z2_EB-mLugwfx3KRnETPoRrpZGGynXWMuv5p5lAj1ZE2kWXMuc9M5Xj330BL4y9190VgUqWPiT-w0QkXvSdvUwxtvt1WHXHGC-Ouvcd6mYdzo4qKWan6A1_3hTfz1d7nxIxJgaoj-3juYVcBUg0SeDhRrmlZioW_J0CgYrdh69eqfiflRb-9zdg139FvCoyDGDwNFdA1d7H2OGtnSMjkgBhNVNmd8iNo3Cxi1QkbI9-rzuta_izaW6v358pUPDku1w5XZuXOM_ukpOEIfs4HGW5tpaPZgcXusIDC5d7_D_FoL3u7PYui_a9mjOVEtdSegqrcGr1-l4RcYY-YMpcMAxW_HTqMhqc31kvhTXljE0zGdU6d_z_6wvMB8l_sl1RWn5vFN0ZKmrLqhAQd9283uArnfmit-hU1ECmx5oCiqlUqVHwEUiC3XNcKbUfWpMGZT28O-Ew4PDs6i39a6EWeCgPcXN-hJ8vtKXO5ON4q0lg3qoQmA15lqoDoXoqrCnY2h2pjCWfhx0Xo8CrEHboBis-H7T6qOk9NyBIw5dFho-OpKU","token_type":"Bearer"}
/// status : 1

LoginModel loginModelFromJson(String str) => LoginModel.fromJson(json.decode(str));
String loginModelToJson(LoginModel data) => json.encode(data.toJson());
class LoginModel {
  LoginModel({
      String? message, 
      SettingInfo? settingInfo, 
      LoginData? data, 
      num? status,}){
    _message = message;
    _settingInfo = settingInfo;
    _data = data;
    _status = status;
}

  LoginModel.fromJson(dynamic json) {
    _message = json['message'];
    _settingInfo = json['setting_info'] != null ? SettingInfo.fromJson(json['setting_info']) : null;
    _data = json['data'] != null ? LoginData.fromJson(json['data']) : null;
    _status = json['status'];
  }
  String? _message;
  SettingInfo? _settingInfo;
  LoginData? _data;
  num? _status;
LoginModel copyWith({  String? message,
  SettingInfo? settingInfo,
  LoginData? data,
  num? status,
}) => LoginModel(  message: message ?? _message,
  settingInfo: settingInfo ?? _settingInfo,
  data: data ?? _data,
  status: status ?? _status,
);
  String? get message => _message;
  SettingInfo? get settingInfo => _settingInfo;
  LoginData? get data => _data;
  num? get status => _status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['message'] = _message;
    if (_settingInfo != null) {
      map['setting_info'] = _settingInfo?.toJson();
    }
    if (_data != null) {
      map['data'] = _data?.toJson();
    }
    map['status'] = _status;
    return map;
  }

}

/// id : 2
/// name : "MNS Technologies"
/// mobile : "9876543210"
/// login_id : ""
/// user_type : 3
/// user_type_name : "non-emplyee"
/// email : "info@mnstechnologies.com"
/// is_active : "Yes"
/// image_path : "http://192.168.1.110:1234/uploads/user/2/689089f25ee60.png"
/// access_token : "eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiI1IiwianRpIjoiOTExMjMzNWQwMzZlZjZmYmI1OWE4OTUyNmQ4NzA3YmE3NTJmYThiYTI3MGU3YTE0Y2Y1ZDA4YTE4NDc4NjY1OGY5MzIzODI4ODJkOTlmZTAiLCJpYXQiOjE3NTY3ODYyMTguMjI0MTUyLCJuYmYiOjE3NTY3ODYyMTguMjI0MTU0LCJleHAiOjE3ODgzMjIyMTguMjA4MjI5LCJzdWIiOiIyIiwic2NvcGVzIjpbXX0.bynBNIgG78MwpLx_F3H3jptRzc5nTV4OYhtxd2W8WarXjpMOhK9BeE2CRl-COrPMvZmMSEJRmU-9m4hjVySaFUhkfedbHfVJdr0oUOyKnaiVM1qzS0OusvLq31Uq3Z2_EB-mLugwfx3KRnETPoRrpZGGynXWMuv5p5lAj1ZE2kWXMuc9M5Xj330BL4y9190VgUqWPiT-w0QkXvSdvUwxtvt1WHXHGC-Ouvcd6mYdzo4qKWan6A1_3hTfz1d7nxIxJgaoj-3juYVcBUg0SeDhRrmlZioW_J0CgYrdh69eqfiflRb-9zdg139FvCoyDGDwNFdA1d7H2OGtnSMjkgBhNVNmd8iNo3Cxi1QkbI9-rzuta_izaW6v358pUPDku1w5XZuXOM_ukpOEIfs4HGW5tpaPZgcXusIDC5d7_D_FoL3u7PYui_a9mjOVEtdSegqrcGr1-l4RcYY-YMpcMAxW_HTqMhqc31kvhTXljE0zGdU6d_z_6wvMB8l_sl1RWn5vFN0ZKmrLqhAQd9283uArnfmit-hU1ECmx5oCiqlUqVHwEUiC3XNcKbUfWpMGZT28O-Ew4PDs6i39a6EWeCgPcXN-hJ8vtKXO5ON4q0lg3qoQmA15lqoDoXoqrCnY2h2pjCWfhx0Xo8CrEHboBis-H7T6qOk9NyBIw5dFho-OpKU"
/// token_type : "Bearer"

LoginData dataFromJson(String str) => LoginData.fromJson(json.decode(str));
String dataToJson(LoginData data) => json.encode(data.toJson());
class LoginData {
  LoginData({
      num? id, 
      String? name, 
      String? mobile, 
      String? loginId, 
      num? userType, 
      String? userTypeName, 
      String? email, 
      String? isActive, 
      String? imagePath, 
      String? accessToken, 
      String? tokenType,}){
    _id = id;
    _name = name;
    _mobile = mobile;
    _loginId = loginId;
    _userType = userType;
    _userTypeName = userTypeName;
    _email = email;
    _isActive = isActive;
    _imagePath = imagePath;
    _accessToken = accessToken;
    _tokenType = tokenType;
}

  LoginData.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _mobile = json['mobile'];
    _loginId = json['login_id'];
    _userType = json['user_type'];
    _userTypeName = json['user_type_name'];
    _email = json['email'];
    _isActive = json['is_active'];
    _imagePath = json['image_path'];
    _accessToken = json['access_token'];
    _tokenType = json['token_type'];
  }
  num? _id;
  String? _name;
  String? _mobile;
  String? _loginId;
  num? _userType;
  String? _userTypeName;
  String? _email;
  String? _isActive;
  String? _imagePath;
  String? _accessToken;
  String? _tokenType;
LoginData copyWith({  num? id,
  String? name,
  String? mobile,
  String? loginId,
  num? userType,
  String? userTypeName,
  String? email,
  String? isActive,
  String? imagePath,
  String? accessToken,
  String? tokenType,
}) => LoginData(  id: id ?? _id,
  name: name ?? _name,
  mobile: mobile ?? _mobile,
  loginId: loginId ?? _loginId,
  userType: userType ?? _userType,
  userTypeName: userTypeName ?? _userTypeName,
  email: email ?? _email,
  isActive: isActive ?? _isActive,
  imagePath: imagePath ?? _imagePath,
  accessToken: accessToken ?? _accessToken,
  tokenType: tokenType ?? _tokenType,
);
  num? get id => _id;
  String? get name => _name;
  String? get mobile => _mobile;
  String? get loginId => _loginId;
  num? get userType => _userType;
  String? get userTypeName => _userTypeName;
  String? get email => _email;
  String? get isActive => _isActive;
  String? get imagePath => _imagePath;
  String? get accessToken => _accessToken;
  String? get tokenType => _tokenType;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['mobile'] = _mobile;
    map['login_id'] = _loginId;
    map['user_type'] = _userType;
    map['user_type_name'] = _userTypeName;
    map['email'] = _email;
    map['is_active'] = _isActive;
    map['image_path'] = _imagePath;
    map['access_token'] = _accessToken;
    map['token_type'] = _tokenType;
    return map;
  }

}

/// android_version : 0
/// ios_version : 0

SettingInfo settingInfoFromJson(String str) => SettingInfo.fromJson(json.decode(str));
String settingInfoToJson(SettingInfo data) => json.encode(data.toJson());
class SettingInfo {
  SettingInfo({
      num? androidVersion, 
      num? iosVersion,}){
    _androidVersion = androidVersion;
    _iosVersion = iosVersion;
}

  SettingInfo.fromJson(dynamic json) {
    _androidVersion = json['android_version'];
    _iosVersion = json['ios_version'];
  }
  num? _androidVersion;
  num? _iosVersion;
SettingInfo copyWith({  num? androidVersion,
  num? iosVersion,
}) => SettingInfo(  androidVersion: androidVersion ?? _androidVersion,
  iosVersion: iosVersion ?? _iosVersion,
);
  num? get androidVersion => _androidVersion;
  num? get iosVersion => _iosVersion;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['android_version'] = _androidVersion;
    map['ios_version'] = _iosVersion;
    return map;
  }

}