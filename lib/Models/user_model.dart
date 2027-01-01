/// نموذج المستخدم (بيانات وهمية مؤقتة مبنية على حقول القسم 6.9 والملحق د.2).
class UserModel {
  const UserModel({
    required this.id,
    required this.username,
    required this.promoterName,
    required this.phone,
    required this.address,
    required this.cityName,
    required this.groupName,
    required this.idCardNumber,
    required this.walletNumber,
    this.branch = 'الفرع الرئيسي - صنعاء',
    this.parentBranch = 'الإدارة العامة',
    this.note = '',
  });

  final String id;
  final String username;
  final String promoterName;
  final String phone;
  final String address;
  final String cityName;
  final String groupName;
  final String idCardNumber;
  final String walletNumber;
  final String branch;
  final String parentBranch;
  final String note;

  UserModel copyWith({
    String? address,
    String? note,
  }) {
    return UserModel(
      id: id,
      username: username,
      promoterName: promoterName,
      phone: phone,
      address: address ?? this.address,
      cityName: cityName,
      groupName: groupName,
      idCardNumber: idCardNumber,
      walletNumber: walletNumber,
      branch: branch,
      parentBranch: parentBranch,
      note: note ?? this.note,
    );
  }
}
