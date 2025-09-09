import 'dart:convert';
/// message : "To Do Updated Successfully!!"
/// data : {}
/// status : 1

EditToDoModel editToDoModelFromJson(String str) => EditToDoModel.fromJson(json.decode(str));
String editToDoModelToJson(EditToDoModel data) => json.encode(data.toJson());
class EditToDoModel {
  EditToDoModel({
      String? message, 
      dynamic data, 
      num? status,}){
    _message = message;
    _data = data;
    _status = status;
}

  EditToDoModel.fromJson(dynamic json) {
    _message = json['message'];
    _data = json['data'];
    _status = json['status'];
  }
  String? _message;
  dynamic _data;
  num? _status;
EditToDoModel copyWith({  String? message,
  dynamic data,
  num? status,
}) => EditToDoModel(  message: message ?? _message,
  data: data ?? _data,
  status: status ?? _status,
);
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