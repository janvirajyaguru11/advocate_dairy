import 'dart:convert';

/// message : "Success"
/// data : [{"id":1,"client_type":"Existing Client","lead_id":"","client_name":"AB Pvt. Ltd","client_id":"2","date":"21-07-2025","time":"04:15 PM","mobile_no":"7016211477","note":"test Sample note","appointment_status":"pending","appointment_comment":"","status_color":""},{"id":2,"client_type":"Existing Client","lead_id":"","client_name":"AB Pvt. Ltd","client_id":"2","date":"04-06-2025","time":"10:18 PM","mobile_no":"1234567891","note":"For Criminal Case","appointment_status":"","appointment_comment":"","status_color":""},{"id":3,"client_type":"Existing Client","lead_id":"","client_name":"shreya shah","client_id":"4","date":"19-06-2025","time":"11:11 AM","mobile_no":"9876589075","note":".....","appointment_status":"","appointment_comment":"","status_color":""},{"id":4,"client_type":"New Client","lead_id":"1","client_name":"Lalit Thakrar","client_id":"","date":"18-06-2025","time":"03:51 PM","mobile_no":"1234568790","note":"test","appointment_status":"","appointment_comment":"","status_color":""},{"id":5,"client_type":"Existing Client","lead_id":"","client_name":"Rahul Patel","client_id":"5","date":"19-06-2025","time":"01:14 PM","mobile_no":"9876589075","note":"test","appointment_status":"","appointment_comment":"","status_color":""},{"id":6,"client_type":"New Client","lead_id":"4","client_name":"Harsh Mehta","client_id":"","date":"14-07-2025","time":"12:00 PM","mobile_no":"8594567533","note":"for case","appointment_status":"","appointment_comment":"","status_color":""},{"id":7,"client_type":"New Client","lead_id":"4","client_name":"Harsh Mehta","client_id":"","date":"14-07-2025","time":"12:00 AM","mobile_no":"8594567533","note":"for case","appointment_status":"","appointment_comment":"","status_color":""},{"id":8,"client_type":"New Client","lead_id":"1","client_name":"Lalit Thakrar","client_id":"","date":"14-07-2025","time":"12:00 AM","mobile_no":"1234568790","note":"for case","appointment_status":"","appointment_comment":"","status_color":""},{"id":9,"client_type":"Existing Client","lead_id":"","client_name":"AB Pvt. Ltd","client_id":"2","date":"14-07-2025","time":"12:00 AM","mobile_no":"1234567891","note":"good morning","appointment_status":"","appointment_comment":"","status_color":""},{"id":10,"client_type":"New Client","lead_id":"4","client_name":"Harsh Mehta","client_id":"","date":"14-07-2025","time":"01:00 AM","mobile_no":"8594567533","note":"for case discussion","appointment_status":"","appointment_comment":"","status_color":""},{"id":11,"client_type":"Existing Client","lead_id":"","client_name":"shreya shah","client_id":"4","date":"14-07-2025","time":"12:00 AM","mobile_no":"9876589075","note":"for case discossion","appointment_status":"","appointment_comment":"","status_color":""},{"id":12,"client_type":"Existing Client","lead_id":"","client_name":"ASHOK Patel","client_id":"7","date":"14-07-2025","time":"12:00 AM","mobile_no":"1234568712","note":"for case","appointment_status":"","appointment_comment":"","status_color":""},{"id":13,"client_type":"New Client","lead_id":"5","client_name":"Mehul Dubay","client_id":"","date":"14-07-2025","time":"12:00 AM","mobile_no":"8596645856","note":"Good evening","appointment_status":"","appointment_comment":"","status_color":""},{"id":14,"client_type":"Existing Client","lead_id":"","client_name":"Apple Inc.","client_id":"9","date":"15-07-2025","time":"02:00 PM","mobile_no":"7458529599","note":"for case discussion of mehul dubay","appointment_status":"","appointment_comment":"","status_color":""},{"id":15,"client_type":"New Client","lead_id":"7","client_name":"KIshan Dhanja","client_id":"","date":"15-07-2025","time":"02:00 PM","mobile_no":"8549663654","note":"for case","appointment_status":"","appointment_comment":"","status_color":""},{"id":16,"client_type":"Existing Client","lead_id":"","client_name":"Kishan Dhanja","client_id":"14","date":"15-07-2025","time":"02:00 PM","mobile_no":"8549663654","note":"for case","appointment_status":"","appointment_comment":"","status_color":""},{"id":17,"client_type":"Existing Client","lead_id":"","client_name":"KIshan Dhanja","client_id":"16","date":"15-07-2025","time":"02:00 PM","mobile_no":"8549663654","note":"for case","appointment_status":"","appointment_comment":"","status_color":""},{"id":18,"client_type":"Existing Client","lead_id":"","client_name":"Fenil Adesara","client_id":"17","date":"14-07-2025","time":"02:00 PM","mobile_no":"7351594566","note":"for the discossion","appointment_status":"","appointment_comment":"","status_color":""},{"id":19,"client_type":"New Client","lead_id":"8","client_name":"Dharam Sanghvi","client_id":"","date":"18-07-2025","time":"03:00 PM","mobile_no":"9578452653","note":"good morning","appointment_status":"","appointment_comment":"","status_color":""},{"id":20,"client_type":"Existing Client","lead_id":"","client_name":"Yasin Jogiya","client_id":"20","date":"23-07-2025","time":"12:36 PM","mobile_no":"8594567589","note":"good","appointment_status":"complete","appointment_comment":"","status_color":""},{"id":21,"client_type":"New Client","lead_id":"8","client_name":"Dharam Sanghvi","client_id":"","date":"16-07-2025","time":"04:00 PM","mobile_no":"9578452653","note":"criminal cas","appointment_status":"complete","appointment_comment":"","status_color":""},{"id":22,"client_type":"Existing Client","lead_id":"","client_name":"Manish bhai Thakkar","client_id":"3","date":"16-07-2025","time":"05:00 PM","mobile_no":"1234568790","note":"For next hiring meeting","appointment_status":"close","appointment_comment":"","status_color":""},{"id":23,"client_type":"New Client","lead_id":"1","client_name":"Lalit Thakrar","client_id":"","date":"28-07-2025","time":"01:12 PM","mobile_no":"1234568790","note":"testtt","appointment_status":"Pending","appointment_comment":"","status_color":""},{"id":24,"client_type":"New Client","lead_id":"-1","client_name":"Virendra Butani","client_id":"","date":"28-07-2025","time":"03:00 PM","mobile_no":"7418529630","note":"testt","appointment_status":"Pending","appointment_comment":"","status_color":""},{"id":25,"client_type":"New Client","lead_id":"-1","client_name":"vgbfdgfg","client_id":"","date":"21-07-2025","time":"04:15 PM","mobile_no":"7016211477","note":"test Sample note","appointment_status":"pending","appointment_comment":"","status_color":""},{"id":26,"client_type":"New Client","lead_id":"10","client_name":"Tusar Bhimani","client_id":"","date":"28-07-2025","time":"03:15 AM","mobile_no":"2345678901","note":"test","appointment_status":"complete","appointment_comment":"","status_color":""},{"id":27,"client_type":"New Client","lead_id":"-1","client_name":"Jyoti Patel","client_id":"","date":"28-07-2025","time":"05:00 AM","mobile_no":"456292939393","note":"testtttt","appointment_status":"Pending","appointment_comment":"","status_color":""},{"id":28,"client_type":"New Client","lead_id":"-1","client_name":"test","client_id":"","date":"21-07-2025","time":"04:00 PM","mobile_no":"3638339889","note":"testy","appointment_status":"Pending","appointment_comment":"","status_color":""},{"id":29,"client_type":"New Client","lead_id":"-1","client_name":"Krishita Sakhiya","client_id":"","date":"30-07-2025","time":"07:15 AM","mobile_no":"12356689073393939","note":"hahaha","appointment_status":"close","appointment_comment":"","status_color":""},{"id":30,"client_type":"Existing Client","lead_id":"","client_name":"Apple Inc.","client_id":"9","date":"30-07-2025","time":"04:30 PM","mobile_no":"6473829200","note":"Bajaj","appointment_status":"Pending","appointment_comment":"","status_color":""},{"id":31,"client_type":"Existing Client","lead_id":"","client_name":"Ajay Danger","client_id":"19","date":"01-09-2025","time":"07:00 PM","mobile_no":"6382929474","note":"Issue","appointment_status":"complete","appointment_comment":"","status_color":""},{"id":32,"client_type":"Existing Client","lead_id":"","client_name":"Apple Inc.","client_id":"9","date":"28-07-2025","time":"06:28 PM","mobile_no":"8283939300","note":"jams","appointment_status":"Pending","appointment_comment":"","status_color":""},{"id":33,"client_type":"New Client","lead_id":"1","client_name":"Lalit Thakrar","client_id":"","date":"30-07-2025","time":"03:30 PM","mobile_no":"3453930303","note":"test","appointment_status":"Pending","appointment_comment":"","status_color":""},{"id":34,"client_type":"New Client","lead_id":"4","client_name":"Harsh Mehta","client_id":"","date":"02-08-2025","time":"12:30 PM","mobile_no":"8594567533","note":"this is very special case","appointment_status":"Pending","appointment_comment":"","status_color":""}]
/// status : 1

AppointmentListModel appointmentListModelFromJson(String str) =>
    AppointmentListModel.fromJson(json.decode(str));

String appointmentListModelToJson(AppointmentListModel data) =>
    json.encode(data.toJson());

class AppointmentListModel {
  AppointmentListModel({
    String? message,
    List<AppointmentList>? data,
    num? status,
  }) {
    _message = message;
    _data = data;
    _status = status;
  }

  AppointmentListModel.fromJson(dynamic json) {
    _message = json['message'];
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(AppointmentList.fromJson(v));
      });
    }
    _status = json['status'];
  }

  String? _message;
  List<AppointmentList>? _data;
  num? _status;

  AppointmentListModel copyWith({
    String? message,
    List<AppointmentList>? data,
    num? status,
  }) =>
      AppointmentListModel(
        message: message ?? _message,
        data: data ?? _data,
        status: status ?? _status,
      );

  String? get message => _message;

  List<AppointmentList>? get data => _data;

  num? get status => _status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['message'] = _message;
    if (_data != null) {
      map['data'] = _data?.map((v) => v.toJson()).toList();
    }
    map['status'] = _status;
    return map;
  }
}

/// id : 1
/// client_type : "Existing Client"
/// lead_id : ""
/// client_name : "AB Pvt. Ltd"
/// client_id : "2"
/// date : "21-07-2025"
/// time : "04:15 PM"
/// mobile_no : "7016211477"
/// note : "test Sample note"
/// appointment_status : "pending"
/// appointment_comment : ""
/// status_color : ""

AppointmentList dataFromJson(String str) =>
    AppointmentList.fromJson(json.decode(str));

String dataToJson(AppointmentList data) => json.encode(data.toJson());

class AppointmentList {
  AppointmentList({
    num? id,
    String? clientType,
    String? leadId,
    String? clientName,
    String? clientId,
    String? date,
    String? time,
    String? mobileNo,
    String? note,
    String? appointmentStatus,
    String? appointmentComment,
    String? statusColor,
  }) {
    _id = id;
    _clientType = clientType;
    _leadId = leadId;
    _clientName = clientName;
    _clientId = clientId;
    _date = date;
    _time = time;
    _mobileNo = mobileNo;
    _note = note;
    _appointmentStatus = appointmentStatus;
    _appointmentComment = appointmentComment;
    _statusColor = statusColor;
  }

  AppointmentList.fromJson(dynamic json) {
    _id = json['id'];
    _clientType = json['client_type'];
    _leadId = json['lead_id'];
    _clientName = json['client_name'];
    _clientId = json['client_id'];
    _date = json['date'];
    _time = json['time'];
    _mobileNo = json['mobile_no'];
    _note = json['note'];
    _appointmentStatus = json['appointment_status'];
    _appointmentComment = json['appointment_comment'];
    _statusColor = json['status_color'];
  }

  num? _id;
  String? _clientType;
  String? _leadId;
  String? _clientName;
  String? _clientId;
  String? _date;
  String? _time;
  String? _mobileNo;
  String? _note;
  String? _appointmentStatus;
  String? _appointmentComment;
  String? _statusColor;

  AppointmentList copyWith({
    num? id,
    String? clientType,
    String? leadId,
    String? clientName,
    String? clientId,
    String? date,
    String? time,
    String? mobileNo,
    String? note,
    String? appointmentStatus,
    String? appointmentComment,
    String? statusColor,
  }) =>
      AppointmentList(
        id: id ?? _id,
        clientType: clientType ?? _clientType,
        leadId: leadId ?? _leadId,
        clientName: clientName ?? _clientName,
        clientId: clientId ?? _clientId,
        date: date ?? _date,
        time: time ?? _time,
        mobileNo: mobileNo ?? _mobileNo,
        note: note ?? _note,
        appointmentStatus: appointmentStatus ?? _appointmentStatus,
        appointmentComment: appointmentComment ?? _appointmentComment,
        statusColor: statusColor ?? _statusColor,
      );

  num? get id => _id;

  String? get clientType => _clientType;

  String? get leadId => _leadId;

  String? get clientName => _clientName;

  String? get clientId => _clientId;

  String? get date => _date;

  String? get time => _time;

  String? get mobileNo => _mobileNo;

  String? get note => _note;

  String? get appointmentStatus => _appointmentStatus;

  String? get appointmentComment => _appointmentComment;

  String? get statusColor => _statusColor;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['client_type'] = _clientType;
    map['lead_id'] = _leadId;
    map['client_name'] = _clientName;
    map['client_id'] = _clientId;
    map['date'] = _date;
    map['time'] = _time;
    map['mobile_no'] = _mobileNo;
    map['note'] = _note;
    map['appointment_status'] = _appointmentStatus;
    map['appointment_comment'] = _appointmentComment;
    map['status_color'] = _statusColor;
    return map;
  }
}
