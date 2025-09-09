import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../../global/constants/resource/resources.dart';
import '../../../../global/widgets/all_widgets.dart';
import '../model/client_details_case_tab_model.dart';

class ClientDetailsCaseTabItem extends StatelessWidget {
  final ClientDetailsCaseTabModel clientDetailsCaseTabModel;

  const ClientDetailsCaseTabItem(
      {super.key, required this.clientDetailsCaseTabModel});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 2.h),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (clientDetailsCaseTabModel.caseNo.isNotEmpty)
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              buildText(
                  text: clientDetailsCaseTabModel.caseNo,
                  style: R.styles.black_16_600),
              SizedBox(height: 1.h)
            ]),
          buildText(
              text: clientDetailsCaseTabModel.clientName,
              style: R.styles.black_15_500),
          SizedBox(height: 1.h),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            buildText(
                text: clientDetailsCaseTabModel.role, style: R.styles.grey_14),
            buildText(
                text: clientDetailsCaseTabModel.fileBy, style: R.styles.grey_14)
          ]),
          SizedBox(height: 1.h),
          buildText(
              text: clientDetailsCaseTabModel.against, style: R.styles.grey_14)
        ]));
  }
}
