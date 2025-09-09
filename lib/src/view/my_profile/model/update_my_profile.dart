import 'dart:convert';

/// message : "Profile Updated Successfully!!"
/// data : {}
/// status : 1

UpdateMyProfile updateMyProfileFromJson(String str) =>
    UpdateMyProfile.fromJson(json.decode(str));

String updateMyProfileToJson(UpdateMyProfile data) =>
    json.encode(data.toJson());

class UpdateMyProfile {
  UpdateMyProfile({String? message, dynamic data, num? status}) {
    _message = message;
    _data = data;
    _status = status;
  }

  UpdateMyProfile.fromJson(dynamic json) {
    _message = json['message'];
    _data = json['data'];
    _status = json['status'];
  }

  String? _message;
  dynamic _data;
  num? _status;

  UpdateMyProfile copyWith({
    String? message,
    dynamic data,
    num? status,
  }) =>
      UpdateMyProfile(
          message: message ?? _message,
          data: data ?? _data,
          status: status ?? _status);

  String? get message => _message;

  dynamic get data => _data;

  num? get status => _status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['message'] = _message;
    map['data'] = _data;
    map['status'] = _status;
    return map;
  }
}
