import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/widgets/all_widgets.dart';
import '../dashboard/dashboard_controller.dart';
import 'board_controller.dart';
import 'component/board_list_item.dart';

class BoardView extends StatelessWidget {
  BoardView({super.key});

  final BoardController controller = Get.put(BoardController());
  final DashboardController dashboardController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: R.colors.white,
        body: SafeArea(
            child: SingleChildScrollView(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
              SizedBox(height: 1.5.h),
              buildStartingTwoCard(),
              SizedBox(height: 0.1.h),
              buildEndingTwoCard(),
              buildHorizontalCalender(),
              SizedBox(height: 1.h),
              buildSelectedDateShow(),
              SizedBox(height: 1.5.h),
              buildListOfBoard()
            ]))));
  }

  buildCardDesign(
      {required String title,
      required String subtitle,
      required Color cardColor,
      required Color headingColor,
      required Color subheadingColor}) {
    return Container(
        margin: EdgeInsets.all(1.h),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10), color: cardColor),
        padding: EdgeInsets.all(2.h),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          buildText(text: title, style: R.styles.font16_600),
          SizedBox(height: 0.5.h),
          AutoSizeText(subtitle,
              maxLines: 1, minFontSize: 11, style: R.styles.font15_400)
        ]));
  }

  buildStartingTwoCard() {
    return Obx(() {
      final totalClient = controller.summary.value.totalClient ?? 0;
      final totalCases = controller.summary.value.totalCases ?? 0;
      return Padding(
          padding: EdgeInsets.symmetric(horizontal: 0.5.h),
          child:
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Expanded(
                child: InkWell(
                    onTap: () {
                      dashboardController.updateCurrentIndex(1);
                    },
                    child: buildCardDesign(
                        title: R.strings.clientHeading,
                        subtitle: totalClient.toString(),
                        cardColor: R.colors.lightSky,
                        headingColor: R.colors.black,
                        subheadingColor: R.colors.black))),
            Expanded(
                child: InkWell(
                    onTap: () {
                      dashboardController.updateCurrentIndex(2);
                    },
                    child: buildCardDesign(
                        title: R.strings.totalCase,
                        subtitle: totalCases.toString(),
                        cardColor: R.colors.lightPurple,
                        headingColor: R.colors.black,
                        subheadingColor: R.colors.black)))
          ]));
    });
  }

  buildEndingTwoCard() {
    return Obx(() {
      final totalToDo = controller.summary.value.totalToDo ?? 0;
      final pendingCase = controller.summary.value.totalCases ?? 0;
      return Padding(
          padding: EdgeInsets.symmetric(horizontal: 0.5.h),
          child:
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Expanded(
                child: InkWell(
                    onTap: () {
                      dashboardController.updateCurrentIndex(3);
                    },
                    child: buildCardDesign(
                        title: R.strings.toDo,
                        subtitle: totalToDo.toString(),
                        cardColor: R.colors.lightOrange,
                        headingColor: R.colors.black,
                        subheadingColor: R.colors.black))),
            Expanded(
                child: InkWell(
                    onTap: () {
                      dashboardController.updateCurrentIndex(2);
                    },
                    child: buildCardDesign(
                        title: R.strings.pendingCase,
                        subtitle: pendingCase.toString(),
                        cardColor: R.colors.lightGreen,
                        headingColor: R.colors.black,
                        subheadingColor: R.colors.black)))
          ]));
    });
  }

  buildListOfBoard() {
    return Obx(() {
      return controller.boardList.isNotEmpty
          ? ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: controller.boardList.length,
              itemBuilder: (context, index) {
                final court = controller.boardList[index];
                return BoardListItem(boardData: court);
              })
          : Center(
              child: buildText(
                  text: R.strings.noDataAvailable, style: R.styles.font16_600));
    });
  }

  buildSelectedDateShow() {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 2.h, vertical: 1.h),
        child: Obx(() {
          final totalCount = controller.summary.value.totalCount ?? 0;
          return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                buildText(
                    text: controller.formattedDate, style: R.styles.font16_400),
                buildText(
                    text: totalCount.toString(), style: R.styles.font16_400)
              ]);
        }));
  }

  buildHorizontalCalender() {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 1.h),
        child: Obx(() => TableCalendar(
            firstDay: DateTime.utc(2010, 10, 16),
            lastDay: DateTime.utc(2030, 3, 14),
            focusedDay: controller.focusedDay.value,
            startingDayOfWeek: StartingDayOfWeek.monday,
            availableGestures: AvailableGestures.horizontalSwipe,
            headerStyle: HeaderStyle(
                titleCentered: true,
                formatButtonVisible: false,
                leftChevronVisible: true,
                rightChevronVisible: true),
            daysOfWeekStyle: DaysOfWeekStyle(
                weekdayStyle: R.styles.boldBlack,
                weekendStyle: R.styles.boldBlack),
            calendarFormat: controller.calendarFormat.value,
            onPageChanged: controller.onPageChanged,
            selectedDayPredicate: (day) =>
                isSameDay(controller.selectedDay.value, day),
            onDaySelected: controller.onDaySelected,
            calendarStyle: CalendarStyle(
                selectedDecoration: BoxDecoration(
                    color: R.colors.lightSky, shape: BoxShape.circle),
                selectedTextStyle: R.styles.black_14_600,
                todayDecoration:
                    BoxDecoration(color: R.colors.blue, shape: BoxShape.circle),
                todayTextStyle: R.styles.white_14_600))));
  }
}

// final BoardController dashboardController = Get.find<BoardController>();
// final boardModel = dashboardController.boardModel.value;
/*
  buildSelectedDateShow() {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 2.h, vertical: 1.h),
        child: Obx(() {
          final totalCount = controller.summary.totalCount ?? 0;
          return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                buildText(
                    text: controller.formattedDate, style: R.styles.font16_400),
                buildText(
                    text: totalCount.toString(), style: R.styles.font16_400)
              ]);
        }));
  }*/

/*
  buildStartingTwoCard() {
    final totalClient = controller.summary.totalClient ?? 0;
    final totalCases = controller.summary.totalCases ?? 0;

    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 0.5.h),
        child:
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Expanded(
              child: InkWell(
                  onTap: () {
                    dashboardController.updateCurrentIndex(1);
                  },
                  child: buildCardDesign(
                      title: R.strings.clientHeading,
                      subtitle: totalClient.toString(),
                      cardColor: R.colors.lightSky,
                      headingColor: R.colors.black,
                      subheadingColor: R.colors.black))),
          Expanded(
              child: InkWell(
                  onTap: () {
                    dashboardController.updateCurrentIndex(2);
                  },
                  child: buildCardDesign(
                      title: R.strings.totalCase,
                      subtitle: totalCases.toString(),
                      cardColor: R.colors.lightPurple,
                      headingColor: R.colors.black,
                      subheadingColor: R.colors.black)))
        ]));
  }
*/

/*
  buildEndingTwoCard() {
    final totalToDo = controller.summary.totalToDo ?? 0;
    final pendingCase = controller.summary.totalCases ?? 0;

    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 0.5.h),
        child:
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Expanded(
              child: InkWell(
                  onTap: () {
                    dashboardController.updateCurrentIndex(3);
                  },
                  child: buildCardDesign(
                      title: R.strings.toDo,
                      subtitle: totalToDo.toString(),
                      cardColor: R.colors.lightOrange,
                      headingColor: R.colors.black,
                      subheadingColor: R.colors.black))),
          Expanded(
              child: InkWell(
                  onTap: () {
                    dashboardController.updateCurrentIndex(2);
                  },
                  child: buildCardDesign(
                      title: R.strings.pendingCase,
                      subtitle: pendingCase.toString(),
                      cardColor: R.colors.lightGreen,
                      headingColor: R.colors.black,
                      subheadingColor: R.colors.black)))
        ]));
  }
*/
/*  buildListOfBoard() {
    return Obx(() {
      final boardList = controller.boardList;
      return ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: boardList.length,
          itemBuilder: (context, index) {
            final court = boardList[index];
            return BoardListItem(boardData: court);
          });
    });
  }*/
