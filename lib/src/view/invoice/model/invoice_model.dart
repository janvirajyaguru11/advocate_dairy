class InvoiceModel {
  String invoiceName;
  String invoiceDate;
  String invoiceDueDate;
  String amount;

  InvoiceModel(
      {required this.invoiceName,
        required this.invoiceDate,
        required this.invoiceDueDate,
        required this.amount});
}
