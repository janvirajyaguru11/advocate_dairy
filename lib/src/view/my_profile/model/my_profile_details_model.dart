import 'dart:convert';
/// message : "Success"
/// data : {"id":2,"first_name":"MNS","middle_name":"","last_name":"Technologies","email":"info@mnstechnologies.com","mobile":"9876543210","image_path":"http://192.168.1.110:1234/uploads/user/2/689089f25ee60.png"}
/// status : 1

MyProfileDetailsModel myProfileDetailsModelFromJson(String str) => MyProfileDetailsModel.fromJson(json.decode(str));
String myProfileDetailsModelToJson(MyProfileDetailsModel data) => json.encode(data.toJson());
class MyProfileDetailsModel {
  MyProfileDetailsModel({
      String? message, 
      MyProfileData? data,
      num? status,}){
    _message = message;
    _data = data;
    _status = status;
}

  MyProfileDetailsModel.fromJson(dynamic json) {
    _message = json['message'];
    _data = json['data'] != null ? MyProfileData.fromJson(json['data']) : null;
    _status = json['status'];
  }
  String? _message;
  MyProfileData? _data;
  num? _status;
  MyProfileDetailsModel copyWith({  String? message,
  MyProfileData? data,
  num? status,
}) => MyProfileDetailsModel(  message: message ?? _message,
  data: data ?? _data,
  status: status ?? _status,
);
  String? get message => _message;
  MyProfileData? get data => _data;
  num? get status => _status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['message'] = _message;
    if (_data != null) {
      map['data'] = _data?.toJson();
    }
    map['status'] = _status;
    return map;
  }

}

/// id : 2
/// first_name : "MNS"
/// middle_name : ""
/// last_name : "Technologies"
/// email : "info@mnstechnologies.com"
/// mobile : "9876543210"
/// image_path : "http://192.168.1.110:1234/uploads/user/2/689089f25ee60.png"

MyProfileData dataFromJson(String str) => MyProfileData.fromJson(json.decode(str));
String dataToJson(MyProfileData data) => json.encode(data.toJson());
class MyProfileData {
  MyProfileData({
      num? id, 
      String? firstName, 
      String? middleName, 
      String? lastName, 
      String? email, 
      String? mobile, 
      String? imagePath,}){
    _id = id;
    _firstName = firstName;
    _middleName = middleName;
    _lastName = lastName;
    _email = email;
    _mobile = mobile;
    _imagePath = imagePath;
}

  MyProfileData.fromJson(dynamic json) {
    _id = json['id'];
    _firstName = json['first_name'];
    _middleName = json['middle_name'];
    _lastName = json['last_name'];
    _email = json['email'];
    _mobile = json['mobile'];
    _imagePath = json['image_path'];
  }
  num? _id;
  String? _firstName;
  String? _middleName;
  String? _lastName;
  String? _email;
  String? _mobile;
  String? _imagePath;
MyProfileData copyWith({  num? id,
  String? firstName,
  String? middleName,
  String? lastName,
  String? email,
  String? mobile,
  String? imagePath,
}) => MyProfileData(  id: id ?? _id,
  firstName: firstName ?? _firstName,
  middleName: middleName ?? _middleName,
  lastName: lastName ?? _lastName,
  email: email ?? _email,
  mobile: mobile ?? _mobile,
  imagePath: imagePath ?? _imagePath,
);
  num? get id => _id;
  String? get firstName => _firstName;
  String? get middleName => _middleName;
  String? get lastName => _lastName;
  String? get email => _email;
  String? get mobile => _mobile;
  String? get imagePath => _imagePath;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['first_name'] = _firstName;
    map['middle_name'] = _middleName;
    map['last_name'] = _lastName;
    map['email'] = _email;
    map['mobile'] = _mobile;
    map['image_path'] = _imagePath;
    return map;
  }

}