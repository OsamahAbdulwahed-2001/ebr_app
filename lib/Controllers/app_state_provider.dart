import 'package:flutter/foundation.dart';
import 'package:yexpress_app/Data/mock_data.dart';
import 'package:yexpress_app/Models/financial_balance_model.dart';
import 'package:yexpress_app/Models/home_info_model.dart';
import 'package:yexpress_app/Models/notification_model.dart';
import 'package:yexpress_app/Models/operation_model.dart';
import 'package:yexpress_app/Models/user_model.dart';

/// مزود حالة مؤقت يدير البيانات الوهمية لجميع الشاشات (بديل موحد مؤقت للـ Providers).
class AppStateProvider extends ChangeNotifier {
  AppStateProvider()
      : _user = MockData.currentUser,
        _operations = List<OperationModel>.from(MockData.initialOperations()),
        _notifications = List<NotificationModel>.from(MockData.initialNotifications()),
        _financialBalance = MockData.financialBalance(),
        _homeInfo = MockData.homeInfo(DateTime.now());

  bool _isLoggedIn = false;
  bool _isOfflineSimulated = false;
  String _pendingPhone = '777123456';
  UserModel _user;
  final List<OperationModel> _operations;
  final List<NotificationModel> _notifications;
  final FinancialBalanceInfo _financialBalance;
  HomeInfoModel _homeInfo;

  bool get isLoggedIn => _isLoggedIn;
  bool get isOfflineSimulated => _isOfflineSimulated;
  String get pendingPhone => _pendingPhone;
  UserModel get user => _user;
  HomeInfoModel get homeInfo => _homeInfo;
  FinancialBalanceInfo get financialBalance => _financialBalance;

  List<OperationModel> get operations => List.unmodifiable(_operations);
  List<OperationModel> get suspendedOperations =>
      _operations.where((op) => op.isSuspended || op.status == OperationStatus.suspended).toList();

  List<NotificationModel> get notifications => List.unmodifiable(_notifications);
  int get unreadNotificationsCount => _notifications.where((n) => !n.isRead).length;

  void setPendingPhone(String phone) {
    _pendingPhone = phone;
    notifyListeners();
  }

  void login(String phone) {
    _pendingPhone = phone;
    _isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }

  void toggleOfflineSimulation([bool? value]) {
    _isOfflineSimulated = value ?? !_isOfflineSimulated;
    notifyListeners();
  }

  void refreshHome() {
    _homeInfo = MockData.homeInfo(DateTime.now());
    notifyListeners();
  }

  void addOperation({
    required String clientName,
    required String phone,
    required String activationCode,
    required double dueAmount,
    required double paidAmount,
    String note = '',
    List<String> attachments = const [],
  }) {
    final nextNum = 1085 + _operations.length;
    final newOp = OperationModel(
      numberRequest: 'OP-2026-$nextNum',
      clientName: clientName,
      phone: phone,
      activationCode: activationCode,
      status: OperationStatus.pending,
      createdAt: DateTime.now(),
      dueAmount: dueAmount,
      paidAmount: paidAmount,
      remainingAmount: (dueAmount - paidAmount).clamp(0, double.infinity),
      branch: _user.branch,
      cityName: _user.cityName,
      userNote: note,
      attachments: attachments,
    );
    _operations.insert(0, newOp);
    _homeInfo = HomeInfoModel(
      todayOperations: _homeInfo.todayOperations + 1,
      totalDailyActivations: _homeInfo.totalDailyActivations,
      totalActivations: _homeInfo.totalActivations,
      rejectedRequests: _homeInfo.rejectedRequests,
      dailyRejectedRequests: _homeInfo.dailyRejectedRequests,
      dailyCommission: _homeInfo.dailyCommission,
      dailyDueAmount: _homeInfo.dailyDueAmount + dueAmount,
      dailyPaidAmount: _homeInfo.dailyPaidAmount + paidAmount,
      dailyRemainingAmount: _homeInfo.dailyRemainingAmount + (dueAmount - paidAmount).clamp(0, double.infinity),
      totalDueAmount: _homeInfo.totalDueAmount + dueAmount,
      totalPaidAmount: _homeInfo.totalPaidAmount + paidAmount,
      totalRemainingAmount: _homeInfo.totalRemainingAmount + (dueAmount - paidAmount).clamp(0, double.infinity),
      currentDate: DateTime.now(),
    );
    _notifications.insert(
      0,
      NotificationModel(
        id: 'NTF-${DateTime.now().millisecondsSinceEpoch}',
        title: 'تم إرسال طلب التفعيل بنجاح',
        body: 'تم تسجيل الطلب ${newOp.numberRequest} باسم $clientName وهو قيد المراجعة.',
        createdAt: DateTime.now(),
        type: NotificationType.activation,
        relatedRequestId: newOp.numberRequest,
      ),
    );
    notifyListeners();
  }

  void resendOperation(String numberRequest) {
    final idx = _operations.indexWhere((o) => o.numberRequest == numberRequest);
    if (idx == -1) return;
    _operations[idx] = _operations[idx].copyWith(
      status: OperationStatus.pending,
      isSuspended: false,
    );
    notifyListeners();
  }

  OperationModel? findOperationById(String id) {
    try {
      return _operations.firstWhere((o) => o.numberRequest == id);
    } catch (_) {
      return null;
    }
  }

  void markNotificationRead(String id) {
    final idx = _notifications.indexWhere((n) => n.id == id);
    if (idx == -1 || _notifications[idx].isRead) return;
    _notifications[idx] = _notifications[idx].copyWith(isRead: true);
    notifyListeners();
  }

  void markAllNotificationsRead() {
    for (var i = 0; i < _notifications.length; i++) {
      _notifications[i] = _notifications[i].copyWith(isRead: true);
    }
    notifyListeners();
  }

  void updateUserNoteAndAddress({String? address, String? note}) {
    _user = _user.copyWith(address: address, note: note);
    notifyListeners();
  }
}
