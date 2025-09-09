import 'dart:convert';

/// message : "Success"
/// data : [{"id":36,"first_name":"Virendra","middle_name":"","last_name":"Butani","gender":"female","mobile_no":"7016211477","alternate_mobile_no":"","email":"vvv@gmail.com","address_line1":"gsahsyas","address_line2":"","zip_code":360320,"country":"India","state":"Gujarat","city":"Rajkot"},{"id":35,"first_name":"hsdjhsgbadhfsdbshvd","middle_name":"","last_name":"Butani","gender":"male","mobile_no":"7016211477","alternate_mobile_no":"","email":"vvv@gmail.com","address_line1":"gsahsyas","address_line2":"","zip_code":360320,"country":"India","state":"Gujarat","city":"Rajkot"},{"id":34,"first_name":"Virendra bbbb","middle_name":"","last_name":"Butani","gender":"female","mobile_no":"7016211477","alternate_mobile_no":"","email":"vvv@gmail.com","address_line1":"gsahsyas","address_line2":"","zip_code":360320,"country":"India","state":"Gujarat","city":"Rajkot"},{"id":33,"first_name":"Virendra","middle_name":"","last_name":"Butani","gender":"female","mobile_no":"7016211477","alternate_mobile_no":"","email":"vvv@gmail.com","address_line1":"gsahsyas","address_line2":"","zip_code":360320,"country":"India","state":"Gujarat","city":"Rajkot"},{"id":32,"first_name":"hsdjhsgbadhfsdbshvd","middle_name":"","last_name":"Butani","gender":"male","mobile_no":"7016211477","alternate_mobile_no":"","email":"vvv@gmail.com","address_line1":"gsahsyas","address_line2":"","zip_code":360320,"country":"India","state":"Gujarat","city":"Rajkot"},{"id":31,"first_name":"Mehul","middle_name":"","last_name":"Dubay","gender":"male","mobile_no":"8547458526","alternate_mobile_no":"","email":"mehul34@gmail.com","address_line1":"Rail nager","address_line2":"","zip_code":360008,"country":"India","state":"Gujarat","city":"AHMEDABAD"},{"id":30,"first_name":"Rushi","middle_name":"","last_name":"Pachani","gender":"male","mobile_no":"9078563423","alternate_mobile_no":"","email":"L&T@gmail.com","address_line1":"Rajkot","address_line2":"","zip_code":360004,"country":"India","state":"Gujarat","city":"Rajkot"},{"id":29,"first_name":"Emran","middle_name":"","last_name":"Hasmi","gender":"male","mobile_no":"9348576789","alternate_mobile_no":"","email":"Emran@gmail.com","address_line1":"Rajkot","address_line2":"","zip_code":360001,"country":"India","state":"Gujarat","city":"Rajkot"},{"id":28,"first_name":"Hardik","middle_name":"","last_name":"Dhandhukiya","gender":"male","mobile_no":"2388888888","alternate_mobile_no":"","email":"cantabil@gmail.com","address_line1":"Rajkot","address_line2":"","zip_code":360005,"country":"India","state":"Gujarat","city":"Rajkot"},{"id":27,"first_name":"Vijay","middle_name":"Kumar","last_name":"Kumar","gender":"male","mobile_no":"8431234789","alternate_mobile_no":"","email":"VIjay@gmail.com","address_line1":"Rajkot","address_line2":"","zip_code":360002,"country":"India","state":"Gujarat","city":"Rajkot"},{"id":26,"first_name":"Shraddha","middle_name":"","last_name":"sojitra","gender":"female","mobile_no":"7392020292","alternate_mobile_no":"","email":"sojitra@gmail.com","address_line1":"tsttt address","address_line2":"","zip_code":360002,"country":"India","state":"Gujarat","city":"Junagadh"},{"id":25,"first_name":"Krish","middle_name":"M.","last_name":"sakhiya","gender":"male","mobile_no":"6293010023","alternate_mobile_no":"","email":"krish@gmail.com","address_line1":"Kalavad road","address_line2":"near Swaminarayan Mandir","zip_code":360005,"country":"India","state":"Gujarat","city":"Rajkot"},{"id":24,"first_name":"Krishita","middle_name":"M.","last_name":"sakhiya","gender":"male","mobile_no":"6293010023","alternate_mobile_no":"","email":"krishita@gmail.com","address_line1":"Kalavad road","address_line2":"near Swaminarayan Mandir","zip_code":360005,"country":"India","state":"Gujarat","city":"Rajkot"},{"id":23,"first_name":"Virendra","middle_name":"","last_name":"Butani","gender":"male","mobile_no":"701621147","alternate_mobile_no":"","email":"vvv@gmail.co","address_line1":"gsahsyas","address_line2":"","zip_code":360320,"country":"India","state":"Gujarat","city":"Rajkot"},{"id":22,"first_name":"Virendra","middle_name":"","last_name":"Butani","gender":"male","mobile_no":"701621147","alternate_mobile_no":"","email":"vvv@gmail.co","address_line1":"gsahsyas","address_line2":"","zip_code":360320,"country":"India","state":"Gujarat","city":"Rajkot"},{"id":21,"first_name":"Kausal","middle_name":"","last_name":"Vachani","gender":"male","mobile_no":"9456325546","alternate_mobile_no":"","email":"kausal@gmail.com","address_line1":"B-501, Kalpwan, kalaward road, nr. Atmiy collage Rajkot","address_line2":"","zip_code":362001,"country":"India","state":"Gujarat","city":"Rajkot"},{"id":20,"first_name":"Yasin","middle_name":"","last_name":"Jogiya","gender":"male","mobile_no":"8594567589","alternate_mobile_no":"","email":"rkempire@gmail.com","address_line1":"Rajkot","address_line2":"","zip_code":375202,"country":"India","state":"Gujarat","city":"Gondal"},{"id":19,"first_name":"Ajay","middle_name":"","last_name":"Danger","gender":"male","mobile_no":"8526458755","alternate_mobile_no":"","email":"ajay@gmail.com","address_line1":"Rajkot","address_line2":"","zip_code":354589,"country":"India","state":"Gujarat","city":"Gondal"},{"id":18,"first_name":"Khushi","middle_name":"","last_name":"Pipdiya","gender":"female","mobile_no":"78945","alternate_mobile_no":"","email":"khushi@gmail.com","address_line1":"Rajkot","address_line2":"","zip_code":360008,"country":"India","state":"Gujarat","city":"Gir Somnath"},{"id":17,"first_name":"Fenil","middle_name":"","last_name":"Adesara","gender":"male","mobile_no":"7351594566","alternate_mobile_no":"","email":"fenil12@gmail.com","address_line1":"Rajkot","address_line2":"","zip_code":360085,"country":"India","state":"Gujarat","city":"Bharuch"},{"id":16,"first_name":"KIshan","middle_name":"","last_name":"Dhanja","gender":"male","mobile_no":"8549663654","alternate_mobile_no":"","email":"dkcreation1@gmail.com","address_line1":"Rajkot","address_line2":"","zip_code":360001,"country":"India","state":"Gujarat","city":"Surendranagar"},{"id":15,"first_name":"Sagar","middle_name":"","last_name":"Soni","gender":"male","mobile_no":"745595","alternate_mobile_no":"","email":"sagar@gmail.com","address_line1":"Rajkot","address_line2":"","zip_code":362021,"country":"India","state":"Rajasthan","city":"BAMBORA"},{"id":14,"first_name":"Kishan","middle_name":"","last_name":"Dhanja","gender":"male","mobile_no":"8549663654","alternate_mobile_no":"","email":"dkcreation@gmail.com","address_line1":"Rajkot","address_line2":"","zip_code":458999,"country":"India","state":"Gujarat","city":"Surendranagar"},{"id":13,"first_name":"Mehul","middle_name":"","last_name":"Dubay","gender":"male","mobile_no":"8596645856","alternate_mobile_no":"","email":"mehul@gmail.com","address_line1":"Jamnager","address_line2":"","zip_code":365489,"country":"India","state":"Gujarat","city":"Anand"},{"id":12,"first_name":"Dhvanesh","middle_name":"","last_name":"Kashyani","gender":"male","mobile_no":"9567584562","alternate_mobile_no":"","email":"dhvanesh@gmail.com","address_line1":"Jamnager","address_line2":"","zip_code":360215,"country":"India","state":"Gujarat","city":"Rajkot"},{"id":11,"first_name":"LG","middle_name":"","last_name":"Electronics","gender":"female","mobile_no":"7458599998","alternate_mobile_no":"","email":"lgelectronics@gmail.com","address_line1":"Rajkot","address_line2":"","zip_code":360004,"country":"India","state":"Gujarat","city":"Porbandar"},{"id":10,"first_name":"Virendra","middle_name":"","last_name":"Butani","gender":"female","mobile_no":"7016211477","alternate_mobile_no":"","email":"vvv@gmail.com","address_line1":"gsahsyas","address_line2":"","zip_code":360320,"country":"India","state":"Gujarat","city":"Rajkot"},{"id":9,"first_name":"Apple","middle_name":"","last_name":"Inc.","gender":"male","mobile_no":"7458529599","alternate_mobile_no":"","email":"harsh123@gmail.com","address_line1":"Rajkot","address_line2":"","zip_code":541112,"country":"India","state":"Gujarat","city":"Rajkot"},{"id":8,"first_name":"Rushi","middle_name":"","last_name":"Pachani","gender":"male","mobile_no":"9578452653","alternate_mobile_no":"","email":"rushi@gmail.com","address_line1":"Valsad","address_line2":"","zip_code":369988,"country":"India","state":"Gujarat","city":"Gandhinagar"},{"id":7,"first_name":"ASHOK","middle_name":"","last_name":"Patel","gender":"male","mobile_no":"1234568712","alternate_mobile_no":"","email":"aadhar@gmail.com","address_line1":"new main bazar","address_line2":"","zip_code":161367,"country":"USA","state":"Calfornia","city":"Los Angeles"},{"id":6,"first_name":"shreya","middle_name":"","last_name":"Patel","gender":"female","mobile_no":"9876589075","alternate_mobile_no":"","email":"shreya1@gmail.com","address_line1":"kalawad Road,Rajkot","address_line2":"","zip_code":360001,"country":"India","state":"Gujarat","city":"Rajkot"},{"id":5,"first_name":"Rahul","middle_name":"","last_name":"Patel","gender":"male","mobile_no":"9876589075","alternate_mobile_no":"","email":"rahul@gmail.com","address_line1":"kalawad road ,rajkot","address_line2":"","zip_code":360001,"country":"India","state":"Gujarat","city":"Rajkot"},{"id":4,"first_name":"shreya","middle_name":"","last_name":"shah","gender":"female","mobile_no":"9876589075","alternate_mobile_no":"","email":"shreya@gmail.com","address_line1":"raiya road., rajkot","address_line2":"","zip_code":360002,"country":"India","state":"Gujarat","city":"Rajkot"},{"id":3,"first_name":"Manish bhai","middle_name":"","last_name":"Thakkar","gender":"male","mobile_no":"1234568790","alternate_mobile_no":"","email":"manish@gmail.com","address_line1":"new bazar","address_line2":"","zip_code":161364,"country":"India","state":"Maharashtra","city":"Mumbai"},{"id":2,"first_name":"AB","middle_name":"","last_name":"Pvt. Ltd","gender":"male","mobile_no":"1234567891","alternate_mobile_no":"","email":"ab@gmail.com","address_line1":"Rajkott","address_line2":"","zip_code":360005,"country":"USA","state":"Calfornia","city":"Los Angeles"},{"id":1,"first_name":"Virendra","middle_name":"","last_name":"Patel","gender":"male","mobile_no":"1234567890","alternate_mobile_no":"","email":"virendra@gmail.com","address_line1":"Kalawad Road","address_line2":"","zip_code":360003,"country":"India","state":"Gujarat","city":"Rajkot"}]
/// status : 1

ClientModel clientModelFromJson(String str) =>
    ClientModel.fromJson(json.decode(str));

String clientModelToJson(ClientModel data) => json.encode(data.toJson());

class ClientModel {
  ClientModel({
    String? message,
    List<ClientData>? data,
    num? status,
  }) {
    _message = message;
    _data = data;
    _status = status;
  }

  ClientModel.fromJson(dynamic json) {
    _message = json['message'];
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(ClientData.fromJson(v));
      });
    }
    _status = json['status'];
  }

  String? _message;
  List<ClientData>? _data;
  num? _status;

  ClientModel copyWith({
    String? message,
    List<ClientData>? data,
    num? status,
  }) =>
      ClientModel(
          message: message ?? _message,
          data: data ?? _data,
          status: status ?? _status);

  String? get message => _message;

  List<ClientData>? get data => _data;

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

/// id : 36
/// first_name : "Virendra"
/// middle_name : ""
/// last_name : "Butani"
/// gender : "female"
/// mobile_no : "7016211477"
/// alternate_mobile_no : ""
/// email : "vvv@gmail.com"
/// address_line1 : "gsahsyas"
/// address_line2 : ""
/// zip_code : 360320
/// country : "India"
/// state : "Gujarat"
/// city : "Rajkot"

ClientData dataFromJson(String str) => ClientData.fromJson(json.decode(str));

String dataToJson(ClientData data) => json.encode(data.toJson());

class ClientData {
  ClientData(
      {num? id,
      String? firstName,
      String? middleName,
      String? lastName,
      String? gender,
      String? mobileNo,
      String? alternateMobileNo,
      String? email,
      String? addressLine1,
      String? addressLine2,
      num? zipCode,
      String? country,
      String? state,
      String? city}) {
    _id = id;
    _firstName = firstName;
    _middleName = middleName;
    _lastName = lastName;
    _gender = gender;
    _mobileNo = mobileNo;
    _alternateMobileNo = alternateMobileNo;
    _email = email;
    _addressLine1 = addressLine1;
    _addressLine2 = addressLine2;
    _zipCode = zipCode;
    _country = country;
    _state = state;
    _city = city;
  }

  ClientData.fromJson(dynamic json) {
    _id = json['id'];
    _firstName = json['first_name'];
    _middleName = json['middle_name'];
    _lastName = json['last_name'];
    _gender = json['gender'];
    _mobileNo = json['mobile_no'];
    _alternateMobileNo = json['alternate_mobile_no'];
    _email = json['email'];
    _addressLine1 = json['address_line1'];
    _addressLine2 = json['address_line2'];
    _zipCode = json['zip_code'];
    _country = json['country'];
    _state = json['state'];
    _city = json['city'];
  }

  num? _id;
  String? _firstName;
  String? _middleName;
  String? _lastName;
  String? _gender;
  String? _mobileNo;
  String? _alternateMobileNo;
  String? _email;
  String? _addressLine1;
  String? _addressLine2;
  num? _zipCode;
  String? _country;
  String? _state;
  String? _city;

  ClientData copyWith(
          {num? id,
          String? firstName,
          String? middleName,
          String? lastName,
          String? gender,
          String? mobileNo,
          String? alternateMobileNo,
          String? email,
          String? addressLine1,
          String? addressLine2,
          num? zipCode,
          String? country,
          String? state,
          String? city}) =>
      ClientData(
          id: id ?? _id,
          firstName: firstName ?? _firstName,
          middleName: middleName ?? _middleName,
          lastName: lastName ?? _lastName,
          gender: gender ?? _gender,
          mobileNo: mobileNo ?? _mobileNo,
          alternateMobileNo: alternateMobileNo ?? _alternateMobileNo,
          email: email ?? _email,
          addressLine1: addressLine1 ?? _addressLine1,
          addressLine2: addressLine2 ?? _addressLine2,
          zipCode: zipCode ?? _zipCode,
          country: country ?? _country,
          state: state ?? _state,
          city: city ?? _city);

  num? get id => _id;

  String? get firstName => _firstName;

  String? get middleName => _middleName;

  String? get lastName => _lastName;

  String? get gender => _gender;

  String? get mobileNo => _mobileNo;

  String? get alternateMobileNo => _alternateMobileNo;

  String? get email => _email;

  String? get addressLine1 => _addressLine1;

  String? get addressLine2 => _addressLine2;

  num? get zipCode => _zipCode;

  String? get country => _country;

  String? get state => _state;

  String? get city => _city;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['first_name'] = _firstName;
    map['middle_name'] = _middleName;
    map['last_name'] = _lastName;
    map['gender'] = _gender;
    map['mobile_no'] = _mobileNo;
    map['alternate_mobile_no'] = _alternateMobileNo;
    map['email'] = _email;
    map['address_line1'] = _addressLine1;
    map['address_line2'] = _addressLine2;
    map['zip_code'] = _zipCode;
    map['country'] = _country;
    map['state'] = _state;
    map['city'] = _city;
    return map;
  }
}
