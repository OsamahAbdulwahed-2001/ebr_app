/// نموذج تفاصيل الإيداع لتاريخ محدد (مستوحى من `DetailDepositModel`).
class DetailDepositModel {
  const DetailDepositModel({
    required this.id,
    required this.date,
    required this.referenceNumber,
    required this.dueAmount,
    required this.paidAmount,
    required this.remainingAmount,
    required this.statusLabel,
    this.adminNote = '',
    this.attachments = const [],
  });

  final String id;
  final DateTime date;
  final String referenceNumber;
  final double dueAmount;
  final double paidAmount;
  final double remainingAmount;
  final String statusLabel;
  final String adminNote;
  final List<String> attachments;
}
