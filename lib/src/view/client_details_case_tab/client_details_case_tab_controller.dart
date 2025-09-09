import 'package:get/get.dart';

import 'model/client_details_case_tab_model.dart';

class ClientDetailsCaseTabController extends GetxController{

  RxList<ClientDetailsCaseTabModel> caseList = <ClientDetailsCaseTabModel>[
    ClientDetailsCaseTabModel(
        caseNo: '',
        clientName: 'Ajay Danger',
        role: '(Respondent)',
        fileBy: 'By : MNS Technologies',
        against: 'ronakbhai'),
    ClientDetailsCaseTabModel(
        caseNo: 'CS-2025/0002',
        clientName: 'Ajay Danger',
        role: '(Respondent)',
        fileBy: 'By : MNS Technologies',
        against: 'janvi + 2'),
    ClientDetailsCaseTabModel(
        caseNo: '',
        clientName: 'Ajay Danger',
        role: '(Respondent)',
        fileBy: 'By : MNS Technologies',
        against: 'ronakbhai'),
    ClientDetailsCaseTabModel(
        caseNo: 'CS-2025/0002',
        clientName: 'Ajay Danger',
        role: '(Respondent)',
        fileBy: 'By : MNS Technologies',
        against: 'janvi + 2'),
    ClientDetailsCaseTabModel(
        caseNo: '',
        clientName: 'Ajay Danger',
        role: '(Respondent)',
        fileBy: 'By : MNS Technologies',
        against: 'ronakbhai'),
    ClientDetailsCaseTabModel(
        caseNo: 'CS-2025/0002',
        clientName: 'Ajay Danger',
        role: '(Respondent)',
        fileBy: 'By : MNS Technologies',
        against: 'janvi + 2'),
    ClientDetailsCaseTabModel(
        caseNo: '',
        clientName: 'Ajay Danger',
        role: '(Respondent)',
        fileBy: 'By : MNS Technologies',
        against: 'ronakbhai'),
    ClientDetailsCaseTabModel(
        caseNo: 'CS-2025/0002',
        clientName: 'Ajay Danger',
        role: '(Respondent)',
        fileBy: 'By : MNS Technologies',
        against: 'janvi + 2')
  ].obs;


}