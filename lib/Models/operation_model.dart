enum OperationStatus {
  approved,
  pending,
  rejected,
  suspended,
}

extension OperationStatusX on OperationStatus {
  String get label => switch (this) {
        OperationStatus.approved => 'مفعّلة',
        OperationStatus.pending => 'قيد التحقق',
        OperationStatus.rejected => 'مرفوضة',
        OperationStatus.suspended => 'معلّقة',
      };

  int get statusId => switch (this) {
        OperationStatus.approved => 1,
        OperationStatus.pending => 2,
        OperationStatus.rejected => 3,
        OperationStatus.suspended => 4,
      };
}

/// نموذج عملية/طلب تفعيل (بيانات وهمية مؤقتة مبنية على الحقول المرشحة في الملحق د.2).
class OperationModel {
  const OperationModel({
    required this.numberRequest,
    required this.clientName,
    required this.phone,
    required this.activationCode,
    required this.status,
    required this.createdAt,
    required this.dueAmount,
    required this.paidAmount,
    required this.remainingAmount,
    required this.branch,
    required this.cityName,
    this.isSuspended = false,
    this.noteAdmin = '',
    this.userNote = '',
    this.attachments = const [],
  });

  final String numberRequest;
  final String clientName;
  final String phone;
  final String activationCode;
  final OperationStatus status;
  final DateTime createdAt;
  final double dueAmount;
  final double paidAmount;
  final double remainingAmount;
  final String branch;
  final String cityName;
  final bool isSuspended;
  final String noteAdmin;
  final String userNote;
  final List<String> attachments;

  OperationModel copyWith({
    OperationStatus? status,
    bool? isSuspended,
    String? activationCode,
    String? userNote,
    List<String>? attachments,
  }) {
    return OperationModel(
      numberRequest: numberRequest,
      clientName: clientName,
      phone: phone,
      activationCode: activationCode ?? this.activationCode,
      status: status ?? this.status,
      createdAt: createdAt,
      dueAmount: dueAmount,
      paidAmount: paidAmount,
      remainingAmount: remainingAmount,
      branch: branch,
      cityName: cityName,
      isSuspended: isSuspended ?? this.isSuspended,
      noteAdmin: noteAdmin,
      userNote: userNote ?? this.userNote,
      attachments: attachments ?? this.attachments,
    );
  }
}
