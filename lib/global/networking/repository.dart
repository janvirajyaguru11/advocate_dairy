import 'dart:io';
import 'package:advocate_dairy/src/view/add_appointment/model/add_appointment_model.dart';
import 'package:advocate_dairy/src/view/appointment/model/appointment_list_model.dart';
import 'package:advocate_dairy/src/view/board/model/board_model.dart';
import 'package:advocate_dairy/src/view/case/model/case_model.dart';
import 'package:advocate_dairy/src/view/change_password/model/change_password_model.dart';
import 'package:advocate_dairy/src/view/client/model/client_model.dart';
import 'package:advocate_dairy/src/view/client_details_case_tab/model/client_detail_model.dart';
import 'package:advocate_dairy/src/view/my_profile/model/my_profile_details_model.dart';
import 'package:advocate_dairy/src/view/my_profile/model/update_my_profile.dart';
import 'package:advocate_dairy/src/view/to_do/model/to_do_model.dart';
import 'package:advocate_dairy/src/view/to_do_details/model/to_do_details_model.dart';
import 'package:dio/dio.dart';
import 'package:dio/dio.dart' as dio_data;
import 'package:dio/io.dart';
import '../../src/view/login/model/login_model.dart';
import '../../src/view/to_do/model/add_to_do_model.dart';
import '../../src/view/to_do/model/edit_to_do_model.dart';
import '../../src/view/to_do/model/to_do_comment_model.dart';
import '../preference/user_preference.dart';
import '../utils/logger.dart';
import 'endpoints.dart';
import 'login_interceptor.dart';

class AppRepository {
  static String msg = "";
  static Dio dio = Dio();

  static void init() {
    dio = Dio(BaseOptions(
        headers: header(),
        baseUrl: EndPoints.baseUrl,
        connectTimeout: Duration(seconds: 60),
        receiveTimeout: Duration(seconds: 60),
        contentType: 'application/json',
        responseType: ResponseType.json));
    IOHttpClientAdapter? httpClient =
        dio.httpClientAdapter as IOHttpClientAdapter?;
    httpClient!.onHttpClientCreate = (HttpClient client) {
      client.badCertificateCallback =
          (X509Certificate cert, String host, int port) {
        return true;
      };
      return null;
    };
    dio.interceptors.add(LoginInterceptor());
  }

  static header() {
    String token = '';
    if (AppSession.getToken() != '') {
      token = AppSession.getToken();
    }
    Map<String, String> commonHeaders = {
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
      'Platform': '1'
    };
    return commonHeaders;
  }

  static Future<LoginModel> loginUser(
      {required String email,
      required String password,
      required String DeviceModel,
      required String DeviceId,
      required int DeviceVersion,
      required String fcm_token}) async {
    try {
      var formData = dio_data.FormData.fromMap({
        'email': email,
        'password': password,
        'Platform': Platform.isAndroid ? 'android' : 'ios',
        'DeviceModel': DeviceModel,
        'DeviceId': DeviceId,
        'DeviceVersion': DeviceVersion,
        'fcm_token': fcm_token
      });
      var response = await dio.post(EndPoints.login, data: formData);
      switch (response.statusCode) {
        case 200:
          logPrint('Response : $response');
          return LoginModel.fromJson(response.data);
        default:
          throw Exception('Login failed with status: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        logPrint('Error while login: ${e.response!.data}');
      } else {
        logPrint('Login failed: $e');
      }
      throw {};
    }
  }

  static Future<AddAppointmentModel> addAppointment(
      {required String client_type,
      required String lead_id,
      required String client_name,
      required String client_id,
      required String mobile_no,
      required String date,
      required String time,
      required String note,
      required String appointment_status_id}) async {
    try {
      var formData = dio_data.FormData.fromMap({
        'client_type': client_type,
        'lead_id': lead_id,
        'client_name': client_name,
        'client_id': client_id,
        'mobile_no': mobile_no,
        'date': date,
        'time': time,
        'note': note,
        'appointment_status_id': appointment_status_id
      });
      var response = await dio.post(EndPoints.addAppointment, data: formData);
      switch (response.statusCode) {
        case 200:
          logPrint('Response : $response');
          return AddAppointmentModel.fromJson(response.data);
        default:
          throw Exception('Login failed with status: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        logPrint('Error while login: ${e.response!.data}');
      } else {
        logPrint('Login failed: $e');
      }
      throw {};
    }
  }

  static Future<ChangePasswordModel> changePassword(
      {required String old_password,
      required String new_password,
      required String confirm_password}) async {
    try {
      var formData = dio_data.FormData.fromMap({
        'old_password': old_password,
        'new_password': new_password,
        'confirm_password': confirm_password
      });
      var response = await dio.post(EndPoints.changePassword, data: formData);
      switch (response.statusCode) {
        case 200:
          logPrint('Response : $response');
          return ChangePasswordModel.fromJson(response.data);
        default:
          throw Exception('Login failed with status: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        logPrint('Error while login: ${e.response!.data}');
      } else {
        logPrint('Login failed: $e');
      }
      throw {};
    }
  }

  static Future<AddToDoModel> addToDo(
      {required String date,
      required String due_date,
      required String task_title,
      required String priority,
      required String description}) async {
    try {
      var formData = dio_data.FormData.fromMap({
        'date': date,
        'due_date': due_date,
        'task_title': task_title,
        'priority': priority,
        'description': description
      });
      var response = await dio.post(EndPoints.addToDo, data: formData);
      switch (response.statusCode) {
        case 200:
          logPrint('Response : $response');
          return AddToDoModel.fromJson(response.data);
        default:
          throw Exception('Login failed with status: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        logPrint('Error while login: ${e.response!.data}');
      } else {
        logPrint('Login failed: $e');
      }
      throw {};
    }
  }

  static Future<EditToDoModel> editToDo(
      {required String date,
      required String due_date,
      required String task_title,
      required String priority,
      required String description,
      required String to_do_id}) async {
    try {
      var formData = dio_data.FormData.fromMap({
        'date': date,
        'due_date': due_date,
        'task_title': task_title,
        'priority': priority,
        'description': description,
        'to_do_id': to_do_id
      });
      var response = await dio.post(EndPoints.editToDo, data: formData);
      switch (response.statusCode) {
        case 200:
          logPrint('Response : $response');
          return EditToDoModel.fromJson(response.data);
        default:
          throw Exception('Login failed with status: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        logPrint('Error while login: ${e.response!.data}');
      } else {
        logPrint('Login failed: $e');
      }
      throw {};
    }
  }

  static Future<ToDoCommentModel> addTodoComment({
    required String comment,
    required String id,
  }) async {
    try {
      var formData = dio_data.FormData.fromMap({'comment': comment, 'id': id});
      var response = await dio.post(EndPoints.todoComment, data: formData);
      if (response.statusCode == 200) {
        logPrint('Response : $response');
        final model = ToDoCommentModel.fromJson(response.data);
        if (model.status != 1) {
          throw Exception(model.message ?? 'Unknown API error');
        }
        return model;
      } else {
        throw Exception('Login failed with status: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        logPrint('Error while adding comment: ${e.response!.data}');
      } else {
        logPrint('Adding comment failed: $e');
      }
      throw {};
    }
  }

  static Future<UpdateMyProfile> updateMyProfile(
      {required String id,
      required String first_name,
      required String middle_name,
      required String last_name,
      required String email,
      required String mobile,
      File? image}) async {
    try {
      var formData = dio_data.FormData.fromMap({
        'id': id,
        'first_name': first_name,
        'middle_name': middle_name,
        'last_name': last_name,
        'email': email,
        'mobile': mobile
      });
      if (image != null) {
        final imageBytes = await image.readAsBytes();
        final multipartImage = dio_data.MultipartFile.fromBytes(imageBytes,
            filename: image.path.split('/').last);
        formData.files.add(MapEntry('image', multipartImage));
      }
      final response = await dio.post(EndPoints.editMyProfile, data: formData);
      switch (response.statusCode) {
        case 200:
          logPrint('Response: $response');
          return UpdateMyProfile.fromJson(response.data);
        default:
          throw Exception(
            'Update profile failed with status: ${response.statusCode}',
          );
      }
    } on DioException catch (e) {
      if (e.response != null) {
        logPrint('Error while updating profile: ${e.response!.data}');
      } else {
        logPrint('Update profile failed: $e');
      }
      throw {};
    }
  }

  static Future<BoardModel> getDashboardData(
      {required String date, required String userId}) async {
    try {
      var params = {'date': date, 'user_id': userId};
      final response =
          await dio.get(EndPoints.getAdminHomePage, queryParameters: params);
      if (response.statusCode == 200) {
        return BoardModel.fromJson(response.data);
      } else {
        throw Exception('Unexpected status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        logPrint('Error while Dashboard: ${e.response!.data}');
      } else {
        logPrint('Dashboard failed: $e');
      }
      throw {};
    }
  }

  static Future<ClientModel> getClient() async {
    try {
      final response = await dio.get(EndPoints.getClient);
      if (response.statusCode == 200) {
        return ClientModel.fromJson(response.data);
      } else {
        throw Exception('Unexpected status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        logPrint('Error while login: ${e.response!.data}');
      } else {
        logPrint('Client failed: $e');
      }
      throw {};
    }
  }

  /*static Future<ClientDetailModel> getClientDetail({required int id}) async {
    try {
      final response = await dio.get(EndPoints.getClientDetail);
      if (response.statusCode == 200) {
        return ClientDetailModel.fromJson(response.data);
      } else {
        throw Exception('Unexpected status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        logPrint('Error while login: ${e.response!.data}');
      } else {
        logPrint('Client Detail failed: $e');
      }
      throw {};
    }
  }*/

  static Future<ClientDetailModel> getClientDetail({required int id}) async {
    try {
      final response = await dio.get('${EndPoints.getClientDetail}$id');
      if (response.statusCode == 200) {
        return ClientDetailModel.fromJson(response.data);
      } else {
        throw Exception('Unexpected status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        logPrint('Error while getting client detail: ${e.response!.data}');
      } else {
        logPrint('Client Detail failed: $e');
      }
      rethrow; // Better than throwing empty object
    }
  }

  static Future<AppointmentListModel> getAppointment({
    required String date,
  }) async {
    try {
      var params = {'date': date};
      final response =
          await dio.get(EndPoints.getAppointment, queryParameters: params);
      if (response.statusCode == 200) {
        return AppointmentListModel.fromJson(response.data);
      } else {
        throw Exception('Unexpected status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        logPrint('Error while login: ${e.response!.data}');
      } else {
        logPrint('Client failed: $e');
      }
      throw {};
    }
  }

  static Future<ToDoModel> getToDOList() async {
    try {
      final response = await dio.get(EndPoints.getToDo);
      if (response.statusCode == 200) {
        return ToDoModel.fromJson(response.data);
      } else {
        throw Exception('Unexpected status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        logPrint('Error while login: ${e.response!.data}');
      } else {
        logPrint('To Do failed: $e');
      }
      throw {};
    }
  }

  static Future<CaseModel> getCaseList({required String date}) async {
    try {
      var params = {'date_filter': date};
      final response =
          await dio.get(EndPoints.getCase, queryParameters: params);
      if (response.statusCode == 200) {
        logPrint('Response Case: $response');
        return CaseModel.fromJson(response.data);
      } else {
        throw Exception('Unexpected status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        logPrint('Error while Case list: ${e.response!.data}');
      } else {
        logPrint('Case Details failed: $e');
      }
      throw {};
    }
  }

  static Future<MyProfileDetailsModel> getMyProfileData(
      {required String id}) async {
    var params = {'id': id};
    try {
      final response =
          await dio.get(EndPoints.getMyProfileDetail, queryParameters: params);
      if (response.statusCode == 200) {
        return MyProfileDetailsModel.fromJson(response.data);
      } else {
        throw Exception('Unexpected status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        logPrint('Error while login: ${e.response!.data}');
      } else {
        logPrint('To Do failed: $e');
      }
      throw {};
    }
  }

  static Future<ToDoDetailsModel> getToDoDetail({required int id}) async {
    try {
      final response = await dio.get('${EndPoints.getToDoDetail}$id');
      if (response.statusCode == 200) {
        return ToDoDetailsModel.fromJson(response.data);
      } else {
        throw Exception('Unexpected status code: ${response.statusCode}');
      }
    } catch (e) {
      throw {};
    }
  }
}

/* static Future<UpdateMyProfile> updateMyProfile(
      {required String id,
      required String first_name,
      required String middle_name,
      required String last_name,
      required String email,
      required String mobile,
      File? image}) async {
    try {
      var formData = dio_data.FormData.fromMap({
        'id': id,
        'first_name': first_name,
        'middle_name': middle_name,
        'last_name': last_name,
        'email': email,
        'mobile': mobile
      });
      if (image != null) {
        final imageBytes = await image
            .readAsBytes(); //binary data of the image , read file form bytes
        final multipartImage = dio_data.MultipartFile.fromBytes(imageBytes,
            filename: image.path.split('/').last); //break karva mate
        formMap['image'] = multipartImage;
      }
      final formData = dio_data.FormData.fromMap(formMap);
      final response = await dio.post(EndPoints.editMyProfile, data: formData);
      switch (response.statusCode) {
        case 200:
          logPrint('Response: $response');
          return UpdateMyProfile.fromJson(response.data);
        default:
          throw Exception(
              'Update profile failed with status: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        logPrint('Error while updating profile: ${e.response!.data}');
      } else {
        logPrint('Update profile failed: $e');
      }
      throw {};
    }
  }*/

/*static Future<ToDoCommentModel> addTodoComment({
    required String comment,
    required String id,
  }) async {
    try {
      var formData = dio_data.FormData.fromMap({
        'comment': comment,
        'todo_id': id,
      });
      var response = await dio.post(EndPoints.todoComment, data: formData);
      switch (response.statusCode) {
        case 200:
          logPrint('Response : $response');
          return ToDoCommentModel.fromJson(response.data);
        default:
          throw Exception('Login failed with status: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        logPrint('Error while login: ${e.response!.data}');
      } else {
        logPrint('Login failed: $e');
      }
      throw {};
    }
  }*/

// final response = await dio.get(EndPoints.getToDoDetail $id);

/*
  static Future<ToDoDetailsModel> getToDoDetail({required int id}) async {
    try {
      final response = await dio.get(EndPoints.getToDoDetail);
      if (response.statusCode == 200) {
        return ToDoDetailsModel.fromJson(response.data);
      } else {
        throw Exception('Unexpected status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        logPrint('Error while login: ${e.response!.data}');
      } else {
        logPrint('To Do failed: $e');
      }
      throw {};
    }
  }
*/

/*
  static Future<UpdateMyProfile> updateMyProfile(
      {required String id,
      required String first_name,
      required String middle_name,
      required String last_name,
      required String email,
      required String mobile,
      required File image}) async {
    try {
      var formData = dio_data.FormData.fromMap({
        'id': id,
        'first_name': first_name,
        'middle_name': middle_name,
        'last_name': last_name,
        'email': email,
        'mobile': mobile,
        'image': image
      });
      var response = await dio.post(EndPoints.editMyProfile, data: formData);
      switch (response.statusCode) {
        case 200:
          logPrint('Response : $response');
          return UpdateMyProfile.fromJson(response.data);
        default:
          throw Exception('Login failed with status: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        logPrint('Error while login: ${e.response!.data}');
      } else {
        logPrint('Login failed: $e');
      }
      throw {};
    }
  }*/

/*static Future<UpdateMyProfile> updateMyProfile({
    required String id,
    required String first_name,
    required String middle_name,
    required String last_name,
    required String email,
    required String mobile,
    required File image,
  }) async {
    try {
      final imageBytes = await image.readAsBytes();
      final multipartImage =
          dio_data.MultipartFile.fromBytes(imageBytes, filename: 'image');
      var formData = dio_data.FormData.fromMap({
        'id': id,
        'first_name': first_name,
        'middle_name': middle_name,
        'last_name': last_name,
        'email': email,
        'mobile': mobile,
        'image': multipartImage
      });
      var response = await dio.post(EndPoints.editMyProfile, data: formData);
      switch (response.statusCode) {
        case 200:
          logPrint('Response : $response');
          return UpdateMyProfile.fromJson(response.data);
        default:
          throw Exception(
              'Update profile failed with status: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        logPrint('Error while updating profile: ${e.response!.data}');
      } else {
        logPrint('Update profile failed: $e');
      }
      throw {};
    }
  }*/
