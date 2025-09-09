import 'dart:convert';
/// message : "Success"
/// clientAddMorePerson : [{"id":20,"client_id":45,"first_name":"aa","middle_name":"bbb","last_name":"cc","mobile_no":"123456","address":"ftsaf","advocate_name":"2323fgyhg j"}]
/// data : {"id":45,"first_name":"app demo","middle_name":"","last_name":"app","gender":"male","mobile_no":"7016211477","alternate_mobile_no":"","email":"vvv@gmail.com","address_line1":"gsahsyas","address_line2":"","country_id":"1","state_id":"1","city_id":"1","zip_code":360320,"country":"India","state":"Gujarat","city":"Rajkot","reference_name":"vvvvv","reference_mobile_no":"7896541230","add_more_person":"1","add_more_person_type":"Single Advocate"}
/// status : 1

ClientDetailsModel clientDetailsModelFromJson(String str) => ClientDetailsModel.fromJson(json.decode(str));
String clientDetailsModelToJson(ClientDetailsModel data) => json.encode(data.toJson());
class ClientDetailsModel {
  ClientDetailsModel({
      String? message, 
      List<ClientAddMorePerson>? clientAddMorePerson, 
      ClientDetailsData? data, 
      num? status,}){
    _message = message;
    _clientAddMorePerson = clientAddMorePerson;
    _data = data;
    _status = status;
}

  ClientDetailsModel.fromJson(dynamic json) {
    _message = json['message'];
    if (json['clientAddMorePerson'] != null) {
      _clientAddMorePerson = [];
      json['clientAddMorePerson'].forEach((v) {
        _clientAddMorePerson?.add(ClientAddMorePerson.fromJson(v));
      });
    }
    _data = json['data'] != null ? ClientDetailsData.fromJson(json['data']) : null;
    _status = json['status'];
  }
  String? _message;
  List<ClientAddMorePerson>? _clientAddMorePerson;
  ClientDetailsData? _data;
  num? _status;
ClientDetailsModel copyWith({  String? message,
  List<ClientAddMorePerson>? clientAddMorePerson,
  ClientDetailsData? data,
  num? status,
}) => ClientDetailsModel(  message: message ?? _message,
  clientAddMorePerson: clientAddMorePerson ?? _clientAddMorePerson,
  data: data ?? _data,
  status: status ?? _status,
);
  String? get message => _message;
  List<ClientAddMorePerson>? get clientAddMorePerson => _clientAddMorePerson;
  ClientDetailsData? get data => _data;
  num? get status => _status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['message'] = _message;
    if (_clientAddMorePerson != null) {
      map['clientAddMorePerson'] = _clientAddMorePerson?.map((v) => v.toJson()).toList();
    }
    if (_data != null) {
      map['data'] = _data?.toJson();
    }
    map['status'] = _status;
    return map;
  }

}

/// id : 45
/// first_name : "app demo"
/// middle_name : ""
/// last_name : "app"
/// gender : "male"
/// mobile_no : "7016211477"
/// alternate_mobile_no : ""
/// email : "vvv@gmail.com"
/// address_line1 : "gsahsyas"
/// address_line2 : ""
/// country_id : "1"
/// state_id : "1"
/// city_id : "1"
/// zip_code : 360320
/// country : "India"
/// state : "Gujarat"
/// city : "Rajkot"
/// reference_name : "vvvvv"
/// reference_mobile_no : "7896541230"
/// add_more_person : "1"
/// add_more_person_type : "Single Advocate"

ClientDetailsData dataFromJson(String str) => ClientDetailsData.fromJson(json.decode(str));
String dataToJson(ClientDetailsData data) => json.encode(data.toJson());
class ClientDetailsData {
  ClientDetailsData({
      num? id, 
      String? firstName, 
      String? middleName, 
      String? lastName, 
      String? gender, 
      String? mobileNo, 
      String? alternateMobileNo, 
      String? email, 
      String? addressLine1, 
      String? addressLine2, 
      String? countryId, 
      String? stateId, 
      String? cityId, 
      num? zipCode, 
      String? country, 
      String? state, 
      String? city, 
      String? referenceName, 
      String? referenceMobileNo, 
      String? addMorePerson, 
      String? addMorePersonType,}){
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
    _countryId = countryId;
    _stateId = stateId;
    _cityId = cityId;
    _zipCode = zipCode;
    _country = country;
    _state = state;
    _city = city;
    _referenceName = referenceName;
    _referenceMobileNo = referenceMobileNo;
    _addMorePerson = addMorePerson;
    _addMorePersonType = addMorePersonType;
}

  ClientDetailsData.fromJson(dynamic json) {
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
    _countryId = json['country_id'];
    _stateId = json['state_id'];
    _cityId = json['city_id'];
    _zipCode = json['zip_code'];
    _country = json['country'];
    _state = json['state'];
    _city = json['city'];
    _referenceName = json['reference_name'];
    _referenceMobileNo = json['reference_mobile_no'];
    _addMorePerson = json['add_more_person'];
    _addMorePersonType = json['add_more_person_type'];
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
  String? _countryId;
  String? _stateId;
  String? _cityId;
  num? _zipCode;
  String? _country;
  String? _state;
  String? _city;
  String? _referenceName;
  String? _referenceMobileNo;
  String? _addMorePerson;
  String? _addMorePersonType;
ClientDetailsData copyWith({  num? id,
  String? firstName,
  String? middleName,
  String? lastName,
  String? gender,
  String? mobileNo,
  String? alternateMobileNo,
  String? email,
  String? addressLine1,
  String? addressLine2,
  String? countryId,
  String? stateId,
  String? cityId,
  num? zipCode,
  String? country,
  String? state,
  String? city,
  String? referenceName,
  String? referenceMobileNo,
  String? addMorePerson,
  String? addMorePersonType,
}) => ClientDetailsData(  id: id ?? _id,
  firstName: firstName ?? _firstName,
  middleName: middleName ?? _middleName,
  lastName: lastName ?? _lastName,
  gender: gender ?? _gender,
  mobileNo: mobileNo ?? _mobileNo,
  alternateMobileNo: alternateMobileNo ?? _alternateMobileNo,
  email: email ?? _email,
  addressLine1: addressLine1 ?? _addressLine1,
  addressLine2: addressLine2 ?? _addressLine2,
  countryId: countryId ?? _countryId,
  stateId: stateId ?? _stateId,
  cityId: cityId ?? _cityId,
  zipCode: zipCode ?? _zipCode,
  country: country ?? _country,
  state: state ?? _state,
  city: city ?? _city,
  referenceName: referenceName ?? _referenceName,
  referenceMobileNo: referenceMobileNo ?? _referenceMobileNo,
  addMorePerson: addMorePerson ?? _addMorePerson,
  addMorePersonType: addMorePersonType ?? _addMorePersonType,
);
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
  String? get countryId => _countryId;
  String? get stateId => _stateId;
  String? get cityId => _cityId;
  num? get zipCode => _zipCode;
  String? get country => _country;
  String? get state => _state;
  String? get city => _city;
  String? get referenceName => _referenceName;
  String? get referenceMobileNo => _referenceMobileNo;
  String? get addMorePerson => _addMorePerson;
  String? get addMorePersonType => _addMorePersonType;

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
    map['country_id'] = _countryId;
    map['state_id'] = _stateId;
    map['city_id'] = _cityId;
    map['zip_code'] = _zipCode;
    map['country'] = _country;
    map['state'] = _state;
    map['city'] = _city;
    map['reference_name'] = _referenceName;
    map['reference_mobile_no'] = _referenceMobileNo;
    map['add_more_person'] = _addMorePerson;
    map['add_more_person_type'] = _addMorePersonType;
    return map;
  }

}

/// id : 20
/// client_id : 45
/// first_name : "aa"
/// middle_name : "bbb"
/// last_name : "cc"
/// mobile_no : "123456"
/// address : "ftsaf"
/// advocate_name : "2323fgyhg j"

ClientAddMorePerson clientAddMorePersonFromJson(String str) => ClientAddMorePerson.fromJson(json.decode(str));
String clientAddMorePersonToJson(ClientAddMorePerson data) => json.encode(data.toJson());
class ClientAddMorePerson {
  ClientAddMorePerson({
      num? id, 
      num? clientId, 
      String? firstName, 
      String? middleName, 
      String? lastName, 
      String? mobileNo, 
      String? address, 
      String? advocateName,}){
    _id = id;
    _clientId = clientId;
    _firstName = firstName;
    _middleName = middleName;
    _lastName = lastName;
    _mobileNo = mobileNo;
    _address = address;
    _advocateName = advocateName;
}

  ClientAddMorePerson.fromJson(dynamic json) {
    _id = json['id'];
    _clientId = json['client_id'];
    _firstName = json['first_name'];
    _middleName = json['middle_name'];
    _lastName = json['last_name'];
    _mobileNo = json['mobile_no'];
    _address = json['address'];
    _advocateName = json['advocate_name'];
  }
  num? _id;
  num? _clientId;
  String? _firstName;
  String? _middleName;
  String? _lastName;
  String? _mobileNo;
  String? _address;
  String? _advocateName;
ClientAddMorePerson copyWith({  num? id,
  num? clientId,
  String? firstName,
  String? middleName,
  String? lastName,
  String? mobileNo,
  String? address,
  String? advocateName,
}) => ClientAddMorePerson(  id: id ?? _id,
  clientId: clientId ?? _clientId,
  firstName: firstName ?? _firstName,
  middleName: middleName ?? _middleName,
  lastName: lastName ?? _lastName,
  mobileNo: mobileNo ?? _mobileNo,
  address: address ?? _address,
  advocateName: advocateName ?? _advocateName,
);
  num? get id => _id;
  num? get clientId => _clientId;
  String? get firstName => _firstName;
  String? get middleName => _middleName;
  String? get lastName => _lastName;
  String? get mobileNo => _mobileNo;
  String? get address => _address;
  String? get advocateName => _advocateName;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['client_id'] = _clientId;
    map['first_name'] = _firstName;
    map['middle_name'] = _middleName;
    map['last_name'] = _lastName;
    map['mobile_no'] = _mobileNo;
    map['address'] = _address;
    map['advocate_name'] = _advocateName;
    return map;
  }

}