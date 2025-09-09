class ReceivableModel {
  String receivableName;
  String receiptsDate;
  String amount;
  String daysOverDue;
  String invoiceAmount;

  ReceivableModel({
    required this.receivableName,
    required this.receiptsDate,
    required this.amount,
    required this.invoiceAmount,
    required this.daysOverDue,
  });
}
