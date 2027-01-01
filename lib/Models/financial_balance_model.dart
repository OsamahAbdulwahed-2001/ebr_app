import 'package:yexpress_app/Models/detail_deposit_model.dart';

/// ملخص الرصيد المالي وحركته (بيانات وهمية مؤقتة).
class FinancialBalanceInfo {
  const FinancialBalanceInfo({
    required this.totalDue,
    required this.totalPaid,
    required this.totalRemaining,
    required this.withdrawnAmount,
    required this.dailyBalance,
    required this.movements,
  });

  final double totalDue;
  final double totalPaid;
  final double totalRemaining;
  final double withdrawnAmount;
  final double dailyBalance;
  final List<DetailDepositModel> movements;
}
