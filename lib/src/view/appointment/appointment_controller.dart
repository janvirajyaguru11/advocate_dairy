import 'package:advocate_dairy/src/view/appointment/model/appointment_list_model.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../global/networking/repository.dart';
import '../../../global/utils/logger.dart';

class AppointmentController extends GetxController {
  String get displayDate => DateFormat('dd-MM-yyyy').format(selectedDate.value);
  final isLoading = false.obs;

  RxBool isCalendarClicked = false.obs;
  Rx<DateTime> selectedDay = DateTime.now().obs;
  Rx<DateTime> selectedDate = DateTime.now().obs;

  RxList<AppointmentList> appointmentList = <AppointmentList>[].obs;

  @override
  void onInit() {
    super.onInit();
    selectedDate.value = DateTime.now();
    fetchAppointmentList();
  }

  void makePhoneCall(String phoneNumber) async {
    final Uri url = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {}
  }

  void updateAndNavigate(DateTime newDate) {
    selectedDate.value = newDate;
    selectedDay.value = newDate;
    isCalendarClicked.value = true;
    fetchAppointmentList();
    Get.back();
  }

  Future<void> fetchAppointmentList() async {
    isLoading.value = true;
    try {
      final appointmentListModel = await AppRepository.getAppointment(
        date: DateFormat('yyyy-MM-dd').format(selectedDay.value),
      );
      isLoading.value = false;
      if (appointmentListModel.status == 1) {
        appointmentList.clear();
        if (appointmentListModel.data != null) {
          appointmentList.addAll(appointmentListModel.data!);
        }
      } else {
        Fluttertoast.showToast(
          msg: appointmentListModel.message ?? "Failed to load dashboard data.",
        );
      }
    } catch (e) {
      isLoading.value = false;
      logPrint('Failed to load dashboard: $e');
      Fluttertoast.showToast(msg: "An error occurred while fetching data.");
    }
  }


}
