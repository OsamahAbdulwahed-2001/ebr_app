import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:yexpress_app/Constants/app_colors.dart';
import 'package:yexpress_app/Constants/app_strings.dart';
import 'package:yexpress_app/Controllers/app_state_provider.dart';
import 'package:yexpress_app/CustomWidgets/app_card.dart';
import 'package:yexpress_app/CustomWidgets/custom_button.dart';
import 'package:yexpress_app/CustomWidgets/custom_text_field.dart';
import 'package:yexpress_app/Utils/custom_toast.dart';

/// شاشة معلومات الحساب الشخصي (`ProfileInformationScreen` — `/homeScreen/profileScreen/ProfileInformationScreen`).
class ProfileInformationScreen extends StatefulWidget {
  const ProfileInformationScreen({super.key});

  @override
  State<ProfileInformationScreen> createState() => _ProfileInformationScreenState();
}

class _ProfileInformationScreenState extends State<ProfileInformationScreen> {
  late final TextEditingController _addressController;
  late final TextEditingController _noteController;

  @override
  void initState() {
    super.initState();
    final user = context.read<AppStateProvider>().user;
    _addressController = TextEditingController(text: user.address);
    _noteController = TextEditingController(text: user.note);
  }

  @override
  void dispose() {
    _addressController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AppStateProvider>().user;

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.personalAccountInfo)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // تنبيه قيد تعديل المعلومات الشخصية من المواصفات
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.orangeLight,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.primaryOrange.withValues(alpha: 0.35)),
            ),
            child: const Row(
              children: [
                Icon(Icons.info_outline_rounded, color: AppColors.primaryOrange, size: 22),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    AppStrings.contactAdminToEdit,
                    style: TextStyle(
                      fontFamily: 'Tajawal',
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          CustomMainCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                CustomTextFieldDisable(
                  label: AppStrings.promoterName,
                  value: user.promoterName,
                  prefixIcon: Icons.person_outline_rounded,
                ),
                const SizedBox(height: 12),
                CustomTextFieldDisable(
                  label: AppStrings.username,
                  value: user.username,
                  prefixIcon: Icons.alternate_email_rounded,
                ),
                const SizedBox(height: 12),
                CustomTextFieldDisable(
                  label: AppStrings.phoneNumber,
                  value: user.phone,
                  prefixIcon: Icons.phone_android_rounded,
                ),
                const SizedBox(height: 12),
                CustomTextFieldDisable(
                  label: AppStrings.groupName,
                  value: user.groupName,
                  prefixIcon: Icons.groups_outlined,
                ),
                const SizedBox(height: 12),
                CustomTextFieldDisable(
                  label: AppStrings.idCardNumber,
                  value: user.idCardNumber,
                  prefixIcon: Icons.credit_card_outlined,
                ),
                const SizedBox(height: 12),
                CustomTextFieldDisable(
                  label: AppStrings.jawaliWalletNumber,
                  value: user.walletNumber,
                  prefixIcon: Icons.account_balance_wallet_outlined,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          CustomMainCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                CustomTextField(
                  controller: _addressController,
                  label: AppStrings.address,
                  prefixIcon: Icons.location_on_outlined,
                ),
                const SizedBox(height: 12),
                CustomTextField(
                  controller: _noteController,
                  label: AppStrings.yourNote,
                  prefixIcon: Icons.note_alt_outlined,
                  maxLines: 3,
                  textInputAction: TextInputAction.done,
                ),
                const SizedBox(height: 18),
                BrandButton(
                  label: AppStrings.saveChanges,
                  isSecondary: true,
                  onPressed: () {
                    context.read<AppStateProvider>().updateUserNoteAndAddress(
                          address: _addressController.text.trim(),
                          note: _noteController.text.trim(),
                        );
                    CustomToast.show(context, 'تم حفظ التعديلات بنجاح', type: ToastType.success);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
