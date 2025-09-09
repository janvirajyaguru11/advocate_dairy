import 'package:advocate_dairy/global/utils/logger.dart';
import 'package:advocate_dairy/src/view/board/model/board_model.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../global/networking/repository.dart';

class BoardController extends GetxController {
  static BoardController get to => Get.find();
  Rx<CalendarFormat> calendarFormat = CalendarFormat.week.obs;
  Rx<DateTime> focusedDay = DateTime.now().obs;
  Rx<DateTime> selectedDay = DateTime.now().obs;
  RxList<BoardData> boardList = <BoardData>[].obs;
  Rx<Summary> summary = Summary().obs;

  final currentIndex = 0.obs;
  final isLoading = false.obs;

  void updateCurrentIndex(int newIndex) {
    currentIndex.value = newIndex;
  }

  Future<void> fetchDashboardData() async {
    isLoading.value = true;
    try {
      final response = await AppRepository.getDashboardData(
        date: DateFormat('yyyy-MM-dd').format(selectedDay.value),
        userId: '2',
      );
      isLoading.value = false;
      if (response.status == 1) {
        boardList.clear();
        if (response.data != null) {
          boardList.addAll(response.data!);
        }
        summary.value = response.summary!;
      } else {
        Fluttertoast.showToast(
            msg: response.message ?? "Failed to load dashboard data.");
      }
    } catch (e) {
      isLoading.value = false;
      logPrint('Failed to load dashboard: $e');
      Fluttertoast.showToast(msg: "An error occurred while fetching data.");
    }
  }

  void onFormatChanged(CalendarFormat format) {
    if (calendarFormat.value != format) {
      calendarFormat.value = format;
    }
  }

  void onPageChanged(DateTime newFocusedDay) {
    focusedDay.value = newFocusedDay;
  }

  void onDaySelected(DateTime newSelectedDay, DateTime newFocusedDay) {
    if (!isSameDay(selectedDay.value, newSelectedDay)) {
      selectedDay.value = newSelectedDay;
      focusedDay.value = newFocusedDay;
      fetchDashboardData();
    }
  }

  String get formattedDate {
    return DateFormat('dd-MM-yyyy').format(selectedDay.value);
  }
}

/*static void fetchDashboardData() async {
    isLoading.value = true;
    try {
      final response = await AppRepository.getDashboardData(
          date: DateFormat('yyyy-MM-dd').format(selectedDay.value),
          userId: '2');
      isLoading.value = false;
      if (response.status == 1) {
        boardList.clear();
        if (response.data != null) {
          boardList.addAll(response.data!);
        }
        summary.value = response.summary!;
      } else {
        Fluttertoast.showToast(
            msg: response.message ?? "Failed to load dashboard data.");
      }
    } catch (e) {
      isLoading.value = false;
      logPrint('Failed to load dashboard: $e');
      Fluttertoast.showToast(msg: "An error occurred while fetching data.");
    }
  }
*/
