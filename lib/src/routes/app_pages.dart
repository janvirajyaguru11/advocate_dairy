import 'package:advocate_dairy/src/view/about_us/about_us_binding.dart';
import 'package:advocate_dairy/src/view/about_us/about_us_view.dart';
import 'package:advocate_dairy/src/view/add_appointment/add_appointment_binding.dart';
import 'package:advocate_dairy/src/view/add_appointment/add_appointment_view.dart';
import 'package:advocate_dairy/src/view/add_case/add_case_binding.dart';
import 'package:advocate_dairy/src/view/add_case/add_case_view.dart';
import 'package:advocate_dairy/src/view/appointment/appointment_binding.dart';
import 'package:advocate_dairy/src/view/appointment/appointment_view.dart';
import 'package:advocate_dairy/src/view/associate/associate_binding.dart';
import 'package:advocate_dairy/src/view/associate/associate_view.dart';
import 'package:advocate_dairy/src/view/associate_details/associate_details_binding.dart';
import 'package:advocate_dairy/src/view/associate_details/associate_details_view.dart';
import 'package:advocate_dairy/src/view/board/board_binding.dart';
import 'package:advocate_dairy/src/view/board/board_view.dart';
import 'package:advocate_dairy/src/view/case/case_binding.dart';
import 'package:advocate_dairy/src/view/case/case_view.dart';
import 'package:advocate_dairy/src/view/case_details/case_details_binding.dart';
import 'package:advocate_dairy/src/view/case_details/case_details_view.dart';
import 'package:advocate_dairy/src/view/case_history_tab/case_history_tab_binding.dart';
import 'package:advocate_dairy/src/view/case_history_tab/case_history_tab_view.dart';
import 'package:advocate_dairy/src/view/case_transfer/case_transfer_binding.dart';
import 'package:advocate_dairy/src/view/case_transfer/case_transfer_view.dart';
import 'package:advocate_dairy/src/view/change_password/change_password_binding.dart';
import 'package:advocate_dairy/src/view/change_password/change_password_view.dart';
import 'package:advocate_dairy/src/view/client/client_binding.dart';
import 'package:advocate_dairy/src/view/client/client_view.dart';
import 'package:advocate_dairy/src/view/client_details/client_details_binding.dart';
import 'package:advocate_dairy/src/view/client_details/client_details_view.dart';
import 'package:advocate_dairy/src/view/client_details_case_tab/client_details_case_tab_binding.dart';
import 'package:advocate_dairy/src/view/client_details_case_tab/client_details_case_tab_view.dart';
import 'package:advocate_dairy/src/view/client_details_details_tab/client_details_details_tab_binding.dart';
import 'package:advocate_dairy/src/view/client_details_details_tab/client_details_details_tab_view.dart';

import 'package:advocate_dairy/src/view/dashboard/dashboard_binding.dart';
import 'package:advocate_dairy/src/view/dashboard/dashboard_view.dart';
import 'package:advocate_dairy/src/view/edit_associate/edit_associate_binding.dart';
import 'package:advocate_dairy/src/view/edit_associate/edit_associate_view.dart';
import 'package:advocate_dairy/src/view/edit_client/edit_client_binding.dart';
import 'package:advocate_dairy/src/view/edit_client/edit_client_view.dart';
import 'package:advocate_dairy/src/view/file/file_binding.dart';
import 'package:advocate_dairy/src/view/file/file_view.dart';
import 'package:advocate_dairy/src/view/history_court_transfer_tab/history_court_transfer_tab_binding.dart';
import 'package:advocate_dairy/src/view/history_court_transfer_tab/history_court_transfer_tab_view.dart';

import 'package:advocate_dairy/src/view/invoice/invoice_binding.dart';
import 'package:advocate_dairy/src/view/invoice/invoice_view.dart';
import 'package:advocate_dairy/src/view/login/login_binding.dart';
import 'package:advocate_dairy/src/view/login/login_view.dart';
import 'package:advocate_dairy/src/view/more/more_binding.dart';
import 'package:advocate_dairy/src/view/more/more_view.dart';
import 'package:advocate_dairy/src/view/my_profile/my_profile_binding.dart';
import 'package:advocate_dairy/src/view/my_profile/my_profile_view.dart';
import 'package:advocate_dairy/src/view/next_date/next_date_binding.dart';
import 'package:advocate_dairy/src/view/next_date/next_date_view.dart';
import 'package:advocate_dairy/src/view/over_view/over_view_binding.dart';
import 'package:advocate_dairy/src/view/over_view/over_view_view.dart';
import 'package:advocate_dairy/src/view/receipts/receipts_binding.dart';
import 'package:advocate_dairy/src/view/receipts/receipts_view.dart';
import 'package:advocate_dairy/src/view/receivable/receivable_binding.dart';
import 'package:advocate_dairy/src/view/receivable/receivable_view.dart';
import 'package:advocate_dairy/src/view/register/register_binding.dart';
import 'package:advocate_dairy/src/view/register/register_view.dart';
import 'package:advocate_dairy/src/view/select_status/select_status_binding.dart';
import 'package:advocate_dairy/src/view/select_status/select_status_view.dart';
import 'package:advocate_dairy/src/view/splash/splash_binding.dart';
import 'package:advocate_dairy/src/view/splash/splash_view.dart';
import 'package:advocate_dairy/src/view/to_do/to_do_binding.dart';
import 'package:advocate_dairy/src/view/to_do/to_do_view.dart';
import 'package:advocate_dairy/src/view/to_do_details/to_do_details_binding.dart';
import 'package:advocate_dairy/src/view/to_do_details/to_do_details_view.dart';
import 'package:advocate_dairy/src/view/transaction/transaction_binding.dart';
import 'package:advocate_dairy/src/view/transaction/transaction_view.dart';
import 'package:advocate_dairy/src/view/upgrade_plan/upgrade_plan_binding.dart';
import 'package:advocate_dairy/src/view/upgrade_plan/upgrade_plan_view.dart';


import 'package:get/get_navigation/src/routes/get_route.dart';

import '../view/history/history_binding.dart';
import '../view/history/history_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static final routes = [
    GetPage(
        name: Routes.splashView,
        page: () => SplashView(),
        binding: SplashBinding()),
    GetPage(
        name: Routes.dashBoardView,
        page: () => DashboardView(),
        binding: DashboardBinding()),
    GetPage(
        name: Routes.boardView,
        page: () => BoardView(),
        binding: BoardBinding()),
    GetPage(
        name: Routes.clientView,
        page: () => ClientView(),
        binding: ClientBinding()),
    GetPage(
        name: Routes.caseView, page: () => CaseView(), binding: CaseBinding()),
    GetPage(
        name: Routes.toDoView, page: () => ToDoView(), binding: ToDoBinding()),
    GetPage(
        name: Routes.moreView, page: () => MoreView(), binding: MoreBinding()),
    GetPage(
        name: Routes.caseTransferView,
        page: () => CaseTransferView(),
        binding: CaseTransferBinding()),
    GetPage(
        name: Routes.nextDateView,
        page: () => NextDateView(),
        binding: NextDateBinding()),
    GetPage(
        name: Routes.editClientView,
        page: () => EditClientView(),
        binding: EditClientBinding()),
    GetPage(
        name: Routes.clientDetailsView,
        page: () => ClientDetailsView(),
        binding: ClientDetailsBinding()),
    GetPage(
        name: Routes.caseDetails,
        page: () => CaseDetailsView(),
        binding: CaseDetailsBinding()),
    GetPage(
        name: Routes.addCaseView,
        page: () => AddCaseView(),
        binding: AddCaseBinding()),
    GetPage(
        name: Routes.historyDetailView,
        page: () => HistoryView(),
        binding: HistoryBinding()),
    GetPage(
        name: Routes.toDoDetailsView,
        page: () => ToDoDetailsView(),
        binding: ToDoDetailsBinding()),
    GetPage(
        name: Routes.myProfileView,
        page: () => MyProfileView(),
        binding: MyProfileBinding()),
    GetPage(
        name: Routes.changePasswordView,
        page: () => ChangePasswordView(),
        binding: ChangePasswordBinding()),
    GetPage(
        name: Routes.associateView,
        page: () => AssociateView(),
        binding: AssociateBinding()),
    GetPage(
        name: Routes.associateDetailsView,
        page: () => AssociateDetailsView(),
        binding: AssociateDetailsBinding()),
    GetPage(
        name: Routes.editAssociateView,
        page: () => EditAssociateView(),
        binding: EditAssociateBinding()),
    GetPage(
        name: Routes.invoiceView,
        page: () => InvoiceView(),
        binding: InvoiceBinding()),
    GetPage(
        name: Routes.overView,
        page: () => OverViewView(),
        binding: OverViewBinding()),
    GetPage(
        name: Routes.transactionView,
        page: () => TransactionView(),
        binding: TransactionBinding()),
    GetPage(
        name: Routes.receiptsView,
        page: () => ReceiptsView(),
        binding: ReceiptsBindings()),
    GetPage(
        name: Routes.receivableView,
        page: () => ReceivableView(),
        binding: ReceivableBinding()),
    GetPage(
        name: Routes.clientDetailsCaseTabView,
        page: () => ClientDetailsCaseTabView(),
        binding: ClientDetailsCaseTabBinding()),
    GetPage(
        name: Routes.clientDetailsDetailsTabView,
        page: () => ClientDetailsDetailsTabView(),
        binding: ClientDetailsDetailsTabBinding()),
    GetPage(
        name: Routes.historyCourtTransferTabView,
        page: () => HistoryCourtTransferTabView(),
        binding: HistoryCourtTransferTabBinding()),
    GetPage(
        name: Routes.caseHistoryTabView,
        page: () => CaseHistoryTabView(),
        binding: CaseHistoryTabBinding()),
    GetPage(
        name: Routes.registerView,
        page: () => RegisterView(),
        binding: RegisterBinding()),
    GetPage(
        name: Routes.loginView,
        page: () => LoginView(),
        binding: LoginBinding()),
    GetPage(
        name: Routes.aboutUs,
        page: () => AboutUsView(),
        binding: AboutUsBinding()),
    GetPage(
        name: Routes.upgradePlanView,
        page: () => UpgradePlanView(),
        binding: UpgradePlanBinding()),
    GetPage(
        name: Routes.appointmentView,
        page: () => AppointmentView(),
        binding: AppointmentBinding()),
    GetPage(
        name: Routes.addAppointmentView,
        page: () => AddAppointmentView(),
        binding: AddAppointmentBinding()),
    GetPage(
        name: Routes.selectStatusView,
        page: () => SelectStatusView(),
        binding: SelectStatusBinding()),

    GetPage(
        name: Routes.fileView, page: () => FileView(), binding: FileBinding()),


  ];
}
