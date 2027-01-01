/// نموذج مؤشرات الرئيسية (مبني على الملحق د.2 والقسم 10.2 كبيانات وهمية).
class HomeInfoModel {
  const HomeInfoModel({
    required this.todayOperations,
    required this.totalDailyActivations,
    required this.totalActivations,
    required this.rejectedRequests,
    required this.dailyRejectedRequests,
    required this.dailyCommission,
    required this.dailyDueAmount,
    required this.dailyPaidAmount,
    required this.dailyRemainingAmount,
    required this.totalDueAmount,
    required this.totalPaidAmount,
    required this.totalRemainingAmount,
    required this.currentDate,
  });

  final int todayOperations;
  final int totalDailyActivations;
  final int totalActivations;
  final int rejectedRequests;
  final int dailyRejectedRequests;
  final double dailyCommission;
  final double dailyDueAmount;
  final double dailyPaidAmount;
  final double dailyRemainingAmount;
  final double totalDueAmount;
  final double totalPaidAmount;
  final double totalRemainingAmount;
  final DateTime currentDate;
}
