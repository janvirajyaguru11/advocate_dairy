import 'dart:convert';

/// message : "Success"
/// summary : {"totalClient":36,"totalCases":14,"totalToDo":0,"totalAppointment":0,"totalCount":3}
/// data : [{"judge_id":5,"judge_type":"PRINCIPAL DISTRICT JUDGE","count":1,"cases":[{"case_id":13,"message":"Date Not Updated","date":"05-08-2025","client_1":"Khushi Pipdiya","client_2":"khushiii","type":"Petitioner","case_type":"Bankruptcy Case","court_type_id":3,"by_user":"MNS Technologies"}]},{"judge_id":7,"judge_type":"CHIEF JUDICIAL MAGISTRATE","count":2,"cases":[{"case_id":2,"message":"Date Not Updated","date":"06-08-2025","client_1":"Ajay Danger","client_2":"janvi + 2","type":"Respondent","case_type":"Environmental Case","court_type_id":3,"by_user":"MNS Technologies"},{"case_id":14,"message":"Date Not Updated","date":"06-08-2025","client_1":"Ajay Danger","client_2":"gfd","type":"Petitioner","case_type":"Administrative Case","court_type_id":3,"by_user":"MNS Technologies"}]}]
/// status : 1

BoardModel boardModelFromJson(String str) =>
    BoardModel.fromJson(json.decode(str));

String boardModelToJson(BoardModel data) => json.encode(data.toJson());

class BoardModel {
  BoardModel({
    String? message,
    Summary? summary,
    List<BoardData>? data,
    num? status,
  }) {
    _message = message;
    _summary = summary;
    _data = data;
    _status = status;
  }

  BoardModel.fromJson(dynamic json) {
    _message = json['message'];
    _summary =
        json['summary'] != null ? Summary.fromJson(json['summary']) : null;
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(BoardData.fromJson(v));
      });
    }
    _status = json['status'];
  }

  String? _message;
  Summary? _summary;
  List<BoardData>? _data;
  num? _status;

  BoardModel copyWith({
    String? message,
    Summary? summary,
    List<BoardData>? data,
    num? status,
  }) =>
      BoardModel(
        message: message ?? _message,
        summary: summary ?? _summary,
        data: data ?? _data,
        status: status ?? _status,
      );

  String? get message => _message;

  Summary? get summary => _summary;

  List<BoardData>? get data => _data;

  num? get status => _status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['message'] = _message;
    if (_summary != null) {
      map['summary'] = _summary?.toJson();
    }
    if (_data != null) {
      map['data'] = _data?.map((v) => v.toJson()).toList();
    }
    map['status'] = _status;
    return map;
  }
}

/// judge_id : 5
/// judge_type : "PRINCIPAL DISTRICT JUDGE"
/// count : 1
/// cases : [{"case_id":13,"message":"Date Not Updated","date":"05-08-2025","client_1":"Khushi Pipdiya","client_2":"khushiii","type":"Petitioner","case_type":"Bankruptcy Case","court_type_id":3,"by_user":"MNS Technologies"}]

BoardData dataFromJson(String str) => BoardData.fromJson(json.decode(str));

String dataToJson(BoardData data) => json.encode(data.toJson());

class BoardData {
  BoardData({
    num? judgeId,
    String? judgeType,
    num? count,
    List<Cases>? cases,
  }) {
    _judgeId = judgeId;
    _judgeType = judgeType;
    _count = count;
    _cases = cases;
  }

  BoardData.fromJson(dynamic json) {
    _judgeId = json['judge_id'];
    _judgeType = json['judge_type'];
    _count = json['count'];
    if (json['cases'] != null) {
      _cases = [];
      json['cases'].forEach((v) {
        _cases?.add(Cases.fromJson(v));
      });
    }
  }

  num? _judgeId;
  String? _judgeType;
  num? _count;
  List<Cases>? _cases;

  BoardData copyWith({
    num? judgeId,
    String? judgeType,
    num? count,
    List<Cases>? cases,
  }) =>
      BoardData(
        judgeId: judgeId ?? _judgeId,
        judgeType: judgeType ?? _judgeType,
        count: count ?? _count,
        cases: cases ?? _cases,
      );

  num? get judgeId => _judgeId;

  String? get judgeType => _judgeType;

  num? get count => _count;

  List<Cases>? get cases => _cases;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['judge_id'] = _judgeId;
    map['judge_type'] = _judgeType;
    map['count'] = _count;
    if (_cases != null) {
      map['cases'] = _cases?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

/// case_id : 13
/// message : "Date Not Updated"
/// date : "05-08-2025"
/// client_1 : "Khushi Pipdiya"
/// client_2 : "khushiii"
/// type : "Petitioner"
/// case_type : "Bankruptcy Case"
/// court_type_id : 3
/// by_user : "MNS Technologies"

Cases casesFromJson(String str) => Cases.fromJson(json.decode(str));

String casesToJson(Cases data) => json.encode(data.toJson());

class Cases {
  Cases({
    num? caseId,
    String? message,
    String? date,
    String? client1,
    String? client2,
    String? type,
    String? caseType,
    num? courtTypeId,
    String? byUser,
  }) {
    _caseId = caseId;
    _message = message;
    _date = date;
    _client1 = client1;
    _client2 = client2;
    _type = type;
    _caseType = caseType;
    _courtTypeId = courtTypeId;
    _byUser = byUser;
  }

  Cases.fromJson(dynamic json) {
    _caseId = json['case_id'];
    _message = json['message'];
    _date = json['date'];
    _client1 = json['client_1'];
    _client2 = json['client_2'];
    _type = json['type'];
    _caseType = json['case_type'];
    _courtTypeId = json['court_type_id'];
    _byUser = json['by_user'];
  }

  num? _caseId;
  String? _message;
  String? _date;
  String? _client1;
  String? _client2;
  String? _type;
  String? _caseType;
  num? _courtTypeId;
  String? _byUser;

  Cases copyWith({
    num? caseId,
    String? message,
    String? date,
    String? client1,
    String? client2,
    String? type,
    String? caseType,
    num? courtTypeId,
    String? byUser,
  }) =>
      Cases(
          caseId: caseId ?? _caseId,
          message: message ?? _message,
          date: date ?? _date,
          client1: client1 ?? _client1,
          client2: client2 ?? _client2,
          type: type ?? _type,
          caseType: caseType ?? _caseType,
          courtTypeId: courtTypeId ?? _courtTypeId,
          byUser: byUser ?? _byUser);

  num? get caseId => _caseId;

  String? get message => _message;

  String? get date => _date;

  String? get client1 => _client1;

  String? get client2 => _client2;

  String? get type => _type;

  String? get caseType => _caseType;

  num? get courtTypeId => _courtTypeId;

  String? get byUser => _byUser;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['case_id'] = _caseId;
    map['message'] = _message;
    map['date'] = _date;
    map['client_1'] = _client1;
    map['client_2'] = _client2;
    map['type'] = _type;
    map['case_type'] = _caseType;
    map['court_type_id'] = _courtTypeId;
    map['by_user'] = _byUser;
    return map;
  }
}

/// totalClient : 36
/// totalCases : 14
/// totalToDo : 0
/// totalAppointment : 0
/// totalCount : 3

Summary summaryFromJson(String str) => Summary.fromJson(json.decode(str));

String summaryToJson(Summary data) => json.encode(data.toJson());

class Summary {
  Summary({
    num? totalClient,
    num? totalCases,
    num? totalToDo,
    num? totalAppointment,
    num? totalCount,
  }) {
    _totalClient = totalClient;
    _totalCases = totalCases;
    _totalToDo = totalToDo;
    _totalAppointment = totalAppointment;
    _totalCount = totalCount;
  }

  Summary.fromJson(dynamic json) {
    _totalClient = json['totalClient'];
    _totalCases = json['totalCases'];
    _totalToDo = json['totalToDo'];
    _totalAppointment = json['totalAppointment'];
    _totalCount = json['totalCount'];
  }

  num? _totalClient;
  num? _totalCases;
  num? _totalToDo;
  num? _totalAppointment;
  num? _totalCount;

  Summary copyWith({
    num? totalClient,
    num? totalCases,
    num? totalToDo,
    num? totalAppointment,
    num? totalCount,
  }) =>
      Summary(
        totalClient: totalClient ?? _totalClient,
        totalCases: totalCases ?? _totalCases,
        totalToDo: totalToDo ?? _totalToDo,
        totalAppointment: totalAppointment ?? _totalAppointment,
        totalCount: totalCount ?? _totalCount,
      );

  num? get totalClient => _totalClient;

  num? get totalCases => _totalCases;

  num? get totalToDo => _totalToDo;

  num? get totalAppointment => _totalAppointment;

  num? get totalCount => _totalCount;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['totalClient'] = _totalClient;
    map['totalCases'] = _totalCases;
    map['totalToDo'] = _totalToDo;
    map['totalAppointment'] = _totalAppointment;
    map['totalCount'] = _totalCount;
    return map;
  }
}
