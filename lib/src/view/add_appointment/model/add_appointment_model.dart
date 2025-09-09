import 'dart:convert';
/// message : "Appointment Created Successfully!!"
/// data : {}
/// status : 1

AddAppointmentModel addAppointmentModelFromJson(String str) => AddAppointmentModel.fromJson(json.decode(str));
String addAppointmentModelToJson(AddAppointmentModel data) => json.encode(data.toJson());
class AddAppointmentModel {
  AddAppointmentModel({
      String? message, 
      dynamic data, 
      num? status,}){
    _message = message;
    _data = data;
    _status = status;
}

  AddAppointmentModel.fromJson(dynamic json) {
    _message = json['message'];
    _data = json['data'];
    _status = json['status'];
  }
  String? _message;
  dynamic _data;
  num? _status;
AddAppointmentModel copyWith({  String? message,
  dynamic data,
  num? status,
}) => AddAppointmentModel(  message: message ?? _message,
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