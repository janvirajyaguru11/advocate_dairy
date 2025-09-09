import 'package:advocate_dairy/src/view/board/model/board_model.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../../../../global/constants/resource/resources.dart';
import '../../../../global/dialog/case_dialog.dart';
import '../../../../global/widgets/all_widgets.dart';

class BoardListItem extends StatelessWidget {
  final BoardData boardData;

  const BoardListItem({super.key, required this.boardData});

  @override
  Widget build(BuildContext context) {
    final List<Cases>? casesList = boardData.cases;

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(
          width: double.infinity,
          color: R.colors.lightSky,
          padding: EdgeInsets.symmetric(horizontal: 2.h, vertical: 1.h),
          child:
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Expanded(
                child: buildText(
                    text: boardData.judgeType ?? 'No Judge Type',
                    style: R.styles.font16_600)),
            SizedBox(width: 0.5.h),
            buildText(
                text: casesList!.length.toString(), style: R.styles.font16_600)
          ])),
      ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: casesList.length,
          itemBuilder: (context, index) {
            final caseData = casesList[index];
            return InkWell(
                onTap: () {
                  showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return CaseDialog();
                      });
                },
                child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 2.h, vertical: 1.5.h),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          buildText(
                              text: caseData.client1 ?? 'No client',
                              style: R.styles.black_15_600),
                          SizedBox(height: 0.5.h),
                          buildText(
                              text: R.strings.vs, style: R.styles.grey_15),
                          SizedBox(height: 0.5.h),
                          Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                buildText(
                                    text: caseData.client2 ?? 'No client',
                                    style: R.styles.black_15_600),
                                buildText(
                                    text: caseData.date ?? 'No date',
                                    style:
                                        caseData.message == "Date Not Updated"
                                            ? R.styles.darkRed_15_600
                                            : R.styles.black_15_600)
                              ]),
                          SizedBox(height: 1.h),
                          Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                buildText(
                                    text: caseData.message ?? 'No message',
                                    style: R.styles.grey_15),
                                buildText(
                                    text: caseData.byUser ?? 'No user',
                                    style: R.styles.grey_15)
                              ]),
                          SizedBox(height: 1.h),
                          buildText(
                              text: caseData.caseType ?? 'No case type',
                              style: R.styles.grey_15)
                        ])));
          },
          separatorBuilder: (_, __) => buildDivider())
    ]);
  }
}
