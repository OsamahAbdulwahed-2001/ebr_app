/// النصوص العربية المؤكدة من القسم 6 في `FRONTEND_SPECS.md`.
/// حوفظ على صياغتها الأصلية قدر الإمكان.
abstract final class AppStrings {
  // === أ: الهوية والتنقل والإجراءات العامة ===
  static const String appName = 'تسويق ميداني';
  static const String home = 'الرئيسية';
  static const String profile = 'حسابي';
  static const String operations = 'العمليات';
  static const String notifications = 'الاشعارات';
  static const String financialReports = 'التقارير المالية';
  static const String financialMovement = 'الحركة المالية';
  static const String financialBalance = 'الرصيد المالي';
  static const String more = 'المزيد';
  static const String showDetails = 'عرض التفاصيل';
  static const String showAccountInfo = 'عرض معلومات الحساب';
  static const String personalAccountInfo = 'معلومات الحساب الشخصي';
  static const String editAccount = 'تعديل الحساب';
  static const String changePassword = 'تغيير كلمة المرور';
  static const String signIn = 'تسجيل الدخول';
  static const String signOut = 'تسجيل الخروج';
  static const String shareApp = 'مشاركة التطبيق';
  static const String rateApp = 'تقييم التطبيق';
  static const String update = 'تحديث';
  static const String reload = 'إعادة تحميل';
  static const String back = 'رجوع';
  static const String close = 'إغلاق';
  static const String viewMore = 'مشاهدة المزيد';

  // === ب: المصادقة والتحقق وكلمات المرور ===
  static const String otpSentMessage = 'تم ارسال رمز التحقق الى هاتفك';
  static const String enterOtp = 'ادخل رمز التحقق';
  static const String otpResentMessage = 'تم اعادة ارسال كود التحقق';
  static const String enterPhoneForOtp = 'ادخل رقم الهاتف لارسال رمز التحقق';
  static const String enterPhone = 'ادخل رقم الهاتف';
  static const String didntReceiveOtp = 'لم تتلقى رمز التحقق؟';
  static const String resend = 'إعادة ارسال';
  static const String forgotPassword = 'هل نسيت كلمة المرور؟';
  static const String setNewPassword = 'تعيين كلمة مرور جديدة';
  static const String enterNewPasswordHint = 'ادخل كلمة مرور جديدة لتغيير كلمة المرور';
  static const String newPassword = 'كلمة المرور الجديدة';
  static const String oldPassword = 'كلمة المرور القديمة';
  static const String confirmNewPassword = 'تأكيد كلمة المرور الجديدة';
  static const String passwordMismatch = 'كلمة المرور غير متطابقة';
  static const String loginSuccess = 'تم تسجيل الدخول بنجاح';
  static const String invalidCodeEntered = 'الكود الذي قمت بادخاله غير صحيح';
  static const String invalidOtp = 'رمز التحقق غير صحيح';
  static const String invalidCode = 'الكود غير صحيح';
  static const String passwordChangedSuccess = 'تم تغيير كلمة المرور بنجاح';
  static const String verifyToLogin = 'افحص لتسجيل الدخول';
  static const String noAccountForPhone = 'لايوجد حساب مرتبط بهذا الرقم';
  static const String invalidPhone = 'رقم الهاتف غير صحيح';
  static const String otpLengthValidation = 'يجب ان يكود الكود مكون من 6 ارقام';
  static const String passwordDigitValidation = 'يجب ان تحتوي كلمة المرور على رقم واحد على الاقل';
  static const String passwordLengthValidation = 'يجب ان تكون كلمة المرور مكونة من 8 احرف على الاقل';
  static const String passwordLetterValidation = 'يجب ان تحتوي كلمة المرور على حرف واحد على الاقل';
  static const String phoneLengthValidation = 'يجب ان يكون رقم الهاتف مكون من 9 ارقام';
  static const String requestEditedSuccess = 'تم تعديل طلب التفعيل بنجاح';
  static const String requestUpdatedSuccess = 'تم تحديث الطلب بنجاح';
  static const String requestSentSuccess = 'تم إرسال طلب التفعيل بنجاح';

  // === ج: العمليات والطلبات والتفعيل ===
  static const String orderDetails = 'تفاصيل الطلب';
  static const String activationCode = 'رمز التفعيل';
  static const String activateAccount = 'تفعيل الحساب';
  static const String requestAccountActivation = 'طلب تفعيل حساب';
  static const String clientName = 'اسم العميل';
  static const String reject = 'رفض';
  static const String rejected = 'مرفوضة';
  static const String verify = 'تحقق';
  static const String verification = 'التحقق';
  static const String noOperations = 'لا يوجد عمليات';
  static const String noData = 'لا يوجد بيانات';
  static const String logoutConfirm = 'هل انت متاكد من تسجيل الخروج';
  static const String confirm = 'تأكيد';
  static const String alert = 'تنبيه';
  static const String activationCodeLengthValidation = 'يجب ان يكون رمز التفعيل مكونة من 8 ارقام';
  static const String delete = 'حذف';
  static const String continueText = 'متابعة';
  static const String ignore = 'تجاهل';
  static const String cancel = 'الغاء';
  static const String noNotifications = 'لا يوجد اشعارات';
  static const String requiredField = 'حقل اجباري';

  // === د: المالية وتفاصيل الإيداع ===
  static const String totalDueAmount = 'اجمالي المبلغ المستحق';
  static const String totalRemainingAmount = 'اجمالي المبلغ الباقي';
  static const String totalPaidAmount = 'اجمالي المبلغ المدفوع';
  static const String dueAmount = 'المبلغ المستحق';
  static const String paidAmount = 'المبلغ المدفوع';
  static const String remainingAmount = 'المبلغ الباقي';
  static const String attachFile = 'ارفاق ملف';
  static const String adminNote = 'ملاحظة المدير';
  static const String noNote = 'لا يوجد ملاحظة';
  static const String note = 'ملاحظة';
  static const String depositDetailsForDate = 'تفاصيل الإيداع لتاريخ ';
  static const String todayRemainingTotal = 'اجمالي المبلغ الباقي اليوم';
  static const String todayPaidTotal = 'اجمالي المبلغ المدفوع اليوم';
  static const String todayDueTotal = 'اجمالي المبلغ المستحق اليوم';
  static const String todayCommissionsTotal = 'اجمالي عمولات اليوم';
  static const String todayActivatedAccounts = 'اجمالي حسابات اليوم المفعلة';
  static const String todayOperations = 'عمليات اليوم';
  static const String currency = 'ريال';
  static const String q1 = 'الربع الأول';
  static const String q2 = 'الربع الثاني';
  static const String q3 = 'الربع الثالث';
  static const String q4 = 'الربع الرابع';

  // === هـ: الفلترة والبحث ===
  static const String byDate = 'بحسب التاريخ';
  static const String byStatus = 'بحسب الحالة';
  static const String filterByDate = 'الفلترة بحسب التاريخ';
  static const String oldest = 'الاقدم';
  static const String newest = 'الاحدث';
  static const String all = 'الكل';
  static const String selectAll = 'اختيار الكل';
  static const String pickDate = 'اختر تاريخ';
  static const String toDate = ' إلى ';
  static const String maxTwoSelectionWarning = 'لا يمكن اختيار اكثر من 2';
  static const String generalSearch = 'بحث عام';
  static const String searchHint = 'ابحث باسم العميل , رقم الهاتف او رقم العملية';

  // === و: الشبكة والتحديث والأخطاء ===
  static const String checkInternet = 'تأكد من اتصالك بالانترنت';
  static const String noInternet = 'لايوجد اتصال ب الإنترنت';
  static const String newUpdateAvailable = 'تحديث جديد متوفر';
  static const String newUpdateMessage = 'إصدار جديد متوفر يمكنك تحديث هذا التطبيق من متجر Google Play';
  static const String generalError = 'حدث خطأ يرجى المحاولة لاحقا';

  // === ز: حقول معلومات الحساب ===
  static const String phoneNumber = 'رقم الهاتف';
  static const String password = 'كلمة المرور';
  static const String address = 'العنوان';
  static const String username = 'اسم المستخدم';
  static const String groupName = 'اسم المجموعة';
  static const String promoterName = 'اسم المروج';
  static const String idCardNumber = 'رقم البطاقة الشخصية';
  static const String jawaliWalletNumber = 'رقم حافظة جوالي';
  static const String yourNote = 'ملاحظتك';
  static const String saveChanges = 'حفظ التغيرات';
  static const String contactAdminToEdit = 'يرجى التواصل مع الإدارة لتغيير المعلومات الشخصية';
}
