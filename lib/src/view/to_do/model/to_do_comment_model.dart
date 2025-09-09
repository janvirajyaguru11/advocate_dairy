import 'dart:convert';

/// message : "Success"
/// status : 1

ToDoCommentModel toDoCommentModelFromJson(String str) =>
    ToDoCommentModel.fromJson(json.decode(str));

String toDoCommentModelToJson(ToDoCommentModel data) =>
    json.encode(data.toJson());

class ToDoCommentModel {
  ToDoCommentModel({String? message, num? status}) {
    _message = message;
    _status = status;
  }

  ToDoCommentModel.fromJson(dynamic json) {
    _message = json['message'];
    _status = json['status'];
  }

  String? _message;
  num? _status;

  ToDoCommentModel copyWith({String? message, num? status}) => ToDoCommentModel(
        message: message ?? _message,
        status: status ?? _status,
      );

  String? get message => _message;

  num? get status => _status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['message'] = _message;
    map['status'] = _status;
    return map;
  }
}
