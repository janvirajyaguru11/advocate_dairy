import 'dart:convert';

/// message : "Success"
/// data : {"id":1,"date":"06-08-2025","due_date":"07-08-2025","task_title":"task 1","description":"sadsdsdsdsd","comment":"test","priority":"Low","priority_color":"#3d70e5","is_active":"Yes","status":"Completed","status_color":"#0BCE59"}
/// status : 1

ToDoDetailsModel toDoDetailsModelFromJson(String str) =>
    ToDoDetailsModel.fromJson(json.decode(str));

String toDoDetailsModelToJson(ToDoDetailsModel data) =>
    json.encode(data.toJson());

class ToDoDetailsModel {
  ToDoDetailsModel({
    String? message,
    ToDoDetailsData? data,
    num? status,
  }) {
    _message = message;
    _data = data;
    _status = status;
  }

  ToDoDetailsModel.fromJson(dynamic json) {
    _message = json['message'];
    _data =
        json['data'] != null ? ToDoDetailsData.fromJson(json['data']) : null;
    _status = json['status'];
  }

  String? _message;
  ToDoDetailsData? _data;
  num? _status;

  ToDoDetailsModel copyWith({
    String? message,
    ToDoDetailsData? data,
    num? status,
  }) =>
      ToDoDetailsModel(
        message: message ?? _message,
        data: data ?? _data,
        status: status ?? _status,
      );

  String? get message => _message;

  ToDoDetailsData? get data => _data;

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

/// id : 1
/// date : "06-08-2025"
/// due_date : "07-08-2025"
/// task_title : "task 1"
/// description : "sadsdsdsdsd"
/// comment : "test"
/// priority : "Low"
/// priority_color : "#3d70e5"
/// is_active : "Yes"
/// status : "Completed"
/// status_color : "#0BCE59"

ToDoDetailsData dataFromJson(String str) =>
    ToDoDetailsData.fromJson(json.decode(str));

String dataToJson(ToDoDetailsData data) => json.encode(data.toJson());

class ToDoDetailsData {
  ToDoDetailsData({
    num? id,
    String? date,
    String? dueDate,
    String? taskTitle,
    String? description,
    String? comment,
    String? priority,
    String? priorityColor,
    String? isActive,
    String? status,
    String? statusColor,
  }) {
    _id = id;
    _date = date;
    _dueDate = dueDate;
    _taskTitle = taskTitle;
    _description = description;
    _comment = comment;
    _priority = priority;
    _priorityColor = priorityColor;
    _isActive = isActive;
    _status = status;
    _statusColor = statusColor;
  }

  ToDoDetailsData.fromJson(dynamic json) {
    _id = json['id'];
    _date = json['date'];
    _dueDate = json['due_date'];
    _taskTitle = json['task_title'];
    _description = json['description'];
    _comment = json['comment'];
    _priority = json['priority'];
    _priorityColor = json['priority_color'];
    _isActive = json['is_active'];
    _status = json['status'];
    _statusColor = json['status_color'];
  }

  num? _id;
  String? _date;
  String? _dueDate;
  String? _taskTitle;
  String? _description;
  String? _comment;
  String? _priority;
  String? _priorityColor;
  String? _isActive;
  String? _status;
  String? _statusColor;

  ToDoDetailsData copyWith({
    num? id,
    String? date,
    String? dueDate,
    String? taskTitle,
    String? description,
    String? comment,
    String? priority,
    String? priorityColor,
    String? isActive,
    String? status,
    String? statusColor,
  }) =>
      ToDoDetailsData(
        id: id ?? _id,
        date: date ?? _date,
        dueDate: dueDate ?? _dueDate,
        taskTitle: taskTitle ?? _taskTitle,
        description: description ?? _description,
        comment: comment ?? _comment,
        priority: priority ?? _priority,
        priorityColor: priorityColor ?? _priorityColor,
        isActive: isActive ?? _isActive,
        status: status ?? _status,
        statusColor: statusColor ?? _statusColor,
      );

  num? get id => _id;

  String? get date => _date;

  String? get dueDate => _dueDate;

  String? get taskTitle => _taskTitle;

  String? get description => _description;

  String? get comment => _comment;

  String? get priority => _priority;

  String? get priorityColor => _priorityColor;

  String? get isActive => _isActive;

  String? get status => _status;

  String? get statusColor => _statusColor;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['date'] = _date;
    map['due_date'] = _dueDate;
    map['task_title'] = _taskTitle;
    map['description'] = _description;
    map['comment'] = _comment;
    map['priority'] = _priority;
    map['priority_color'] = _priorityColor;
    map['is_active'] = _isActive;
    map['status'] = _status;
    map['status_color'] = _statusColor;
    return map;
  }
}
