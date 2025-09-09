import 'package:advocate_dairy/global/widgets/all_widgets.dart';
import 'package:advocate_dairy/src/routes/app_pages.dart';
import 'package:advocate_dairy/src/view/client/client_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../global/constants/resource/resources.dart';
import '../../../global/constants/string.dart';
import 'component/client_list_item.dart';

class ClientView extends StatelessWidget {
  ClientView({super.key});

  final ClientController controller = Get.put(ClientController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: R.colors.white,
        body: SafeArea(child: Obx(() {
          return controller.clientList.isNotEmpty
              ? ListView.separated(
                  padding: EdgeInsets.symmetric(vertical: 2.h),
                  separatorBuilder: (_, __) => buildDivider(),
                  itemCount: controller.clientList.length,
                  itemBuilder: (context, index) {
                    final clientData = controller.clientList[index];
                    return InkWell(
                        onTap: () {
                          Get.toNamed(Routes.clientDetailsView,
                              arguments: {'id': clientData.id});
                        },
                        child: ClientListItem(
                            clientList: clientData, index: index));
                  })
              : Center(
                  child: buildText(
                      text: R.strings.noDataAvailable,
                      style: R.styles.font16_600));
        })),
        floatingActionButton: FloatingActionButton(
            onPressed: () {
              Get.focusScope?.unfocus();
              Get.toNamed(Routes.editClientView,
                  arguments: {ksArgIsEditing: true});
            },
            backgroundColor: R.colors.blue,
            child: Image.asset(
                color: R.colors.white, R.icons.add, height: 5.h, width: 5.w)));
  }
}

/*     buildListOfBoard() {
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
        }*/

/*
class ClientView extends StatelessWidget {
  ClientView({super.key});

  final DashboardController controller = Get.find<DashboardController>();
  final ClientController clientController = Get.put(ClientController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      } else if (controller.clientModel.value?.data == null ||
          controller.clientModel.value!.data!.isEmpty) {
        return const Center(child: Text("No clients found."));
      } else {
        return ListView.builder(
          itemCount: controller.clientModel.value!.data!.length,
          itemBuilder: (context, index) {
            final client = controller.clientModel.value!.data![index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: clientController.getBackgroundColor(index),
                  child: Text(
                    client.firstName![0],
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                title: Text("${client.firstName} ${client.lastName}"),
                subtitle: Text("Mobile: ${client.mobileNo}"),
                trailing: const Icon(Icons.arrow_forward_ios),
              ),
            );
          },
        );
      }
    });
  }
}
*/
