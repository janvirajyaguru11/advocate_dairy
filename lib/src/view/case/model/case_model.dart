import 'dart:convert';

/// message : "Success"
/// data : [{"id":14,"case_code":"CS-2025/0014","first_hearing_date":"06-08-2025","user_name":"MNS Technologies","client_name":"Ajay Danger","petitioner_respondent":"Petitioner","detail_names":"gfd","date_status":"Date not updated"},{"id":13,"case_code":"CS-2025/0013","first_hearing_date":"05-08-2025","user_name":"MNS Technologies","client_name":"Khushi Pipdiya","petitioner_respondent":"Petitioner","detail_names":"khushiii","date_status":"Date not updated"},{"id":2,"case_code":"CS-2025/0002","first_hearing_date":"06-08-2025","user_name":"MNS Technologies","client_name":"Ajay Danger","petitioner_respondent":"Respondent","detail_names":"janvi + 1","date_status":"Date not updated"}]
/// status : 1

CaseModel caseModelFromJson(String str) => CaseModel.fromJson(json.decode(str));

String caseModelToJson(CaseModel data) => json.encode(data.toJson());

class CaseModel {
  CaseModel({
    String? message,
    List<CaseList>? data,
    num? status,
  }) {
    _message = message;
    _data = data;
    _status = status;
  }

  CaseModel.fromJson(dynamic json) {
    _message = json['message'];
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(CaseList.fromJson(v));
      });
    }
    _status = json['status'];
  }

  String? _message;
  List<CaseList>? _data;
  num? _status;

  CaseModel copyWith({
    String? message,
    List<CaseList>? data,
    num? status,
  }) =>
      CaseModel(
          message: message ?? _message,
          data: data ?? _data,
          status: status ?? _status);

  String? get message => _message;

  List<CaseList>? get data => _data;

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

/// id : 14
/// case_code : "CS-2025/0014"
/// first_hearing_date : "06-08-2025"
/// user_name : "MNS Technologies"
/// client_name : "Ajay Danger"
/// petitioner_respondent : "Petitioner"
/// detail_names : "gfd"
/// date_status : "Date not updated"

CaseList dataFromJson(String str) => CaseList.fromJson(json.decode(str));

String dataToJson(CaseList data) => json.encode(data.toJson());

class CaseList {
  CaseList(
      {num? id,
      String? caseCode,
      String? firstHearingDate,
      String? userName,
      String? clientName,
      String? petitionerRespondent,
      String? detailNames,
      String? dateStatus}) {
    _id = id;
    _caseCode = caseCode;
    _firstHearingDate = firstHearingDate;
    _userName = userName;
    _clientName = clientName;
    _petitionerRespondent = petitionerRespondent;
    _detailNames = detailNames;
    _dateStatus = dateStatus;
  }

  CaseList.fromJson(dynamic json) {
    _id = json['id'];
    _caseCode = json['case_code'];
    _firstHearingDate = json['first_hearing_date'];
    _userName = json['user_name'];
    _clientName = json['client_name'];
    _petitionerRespondent = json['petitioner_respondent'];
    _detailNames = json['detail_names'];
    _dateStatus = json['date_status'];
  }

  num? _id;
  String? _caseCode;
  String? _firstHearingDate;
  String? _userName;
  String? _clientName;
  String? _petitionerRespondent;
  String? _detailNames;
  String? _dateStatus;

  CaseList copyWith(
          {num? id,
          String? caseCode,
          String? firstHearingDate,
          String? userName,
          String? clientName,
          String? petitionerRespondent,
          String? detailNames,
          String? dateStatus}) =>
      CaseList(
          id: id ?? _id,
          caseCode: caseCode ?? _caseCode,
          firstHearingDate: firstHearingDate ?? _firstHearingDate,
          userName: userName ?? _userName,
          clientName: clientName ?? _clientName,
          petitionerRespondent: petitionerRespondent ?? _petitionerRespondent,
          detailNames: detailNames ?? _detailNames,
          dateStatus: dateStatus ?? _dateStatus);

  num? get id => _id;

  String? get caseCode => _caseCode;

  String? get firstHearingDate => _firstHearingDate;

  String? get userName => _userName;

  String? get clientName => _clientName;

  String? get petitionerRespondent => _petitionerRespondent;

  String? get detailNames => _detailNames;

  String? get dateStatus => _dateStatus;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['case_code'] = _caseCode;
    map['first_hearing_date'] = _firstHearingDate;
    map['user_name'] = _userName;
    map['client_name'] = _clientName;
    map['petitioner_respondent'] = _petitionerRespondent;
    map['detail_names'] = _detailNames;
    map['date_status'] = _dateStatus;
    return map;
  }
}
