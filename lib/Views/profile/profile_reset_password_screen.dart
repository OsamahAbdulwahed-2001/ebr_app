import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:yexpress_app/Constants/app_colors.dart';
import 'package:yexpress_app/Constants/app_strings.dart';
import 'package:yexpress_app/CustomWidgets/app_card.dart';
import 'package:yexpress_app/CustomWidgets/custom_button.dart';
import 'package:yexpress_app/CustomWidgets/custom_text_field.dart';
import 'package:yexpress_app/Utils/custom_toast.dart';

/// شاشة تغيير كلمة المرور من داخل الحساب (`ProfileResetPassword` — `/homeScreen/profileScreen/ProfileResetPassword`).
class ProfileResetPasswordScreen extends StatefulWidget {
  const ProfileResetPasswordScreen({super.key});

  @override
  State<ProfileResetPasswordScreen> createState() => _ProfileResetPasswordScreenState();
}

class _ProfileResetPasswordScreenState extends State<ProfileResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _oldController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _oldController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  String? _validateNewPassword(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return AppStrings.requiredField;
    if (v.length < 8) return AppStrings.passwordLengthValidation;
    if (!RegExp(r'\d').hasMatch(v)) return AppStrings.passwordDigitValidation;
    if (!RegExp(r'[A-Za-z\u0600-\u06FF]').hasMatch(v)) {
      return AppStrings.passwordLetterValidation;
    }
    return null;
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    setState(() => _isLoading = false);

    CustomToast.show(context, AppStrings.passwordChangedSuccess, type: ToastType.success);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.changePassword)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: CustomMainCard(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: const BoxDecoration(
                    color: AppColors.purpleLight,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.lock_outline_rounded,
                    color: AppColors.brandPurple,
                    size: 34,
                  ),
                ),
                const SizedBox(height: 18),
                CustomTextField(
                  controller: _oldController,
                  label: AppStrings.oldPassword,
                  hint: '••••••••',
                  prefixIcon: Icons.lock_clock_outlined,
                  isPassword: true,
                  validator: (val) => (val?.isEmpty ?? true) ? AppStrings.requiredField : null,
                ),
                const SizedBox(height: 14),
                CustomTextField(
                  controller: _newController,
                  label: AppStrings.newPassword,
                  hint: '••••••••',
                  prefixIcon: Icons.lock_outline_rounded,
                  isPassword: true,
                  validator: _validateNewPassword,
                ),
                const SizedBox(height: 14),
                CustomTextField(
                  controller: _confirmController,
                  label: AppStrings.confirmNewPassword,
                  hint: '••••••••',
                  prefixIcon: Icons.lock_outline_rounded,
                  isPassword: true,
                  textInputAction: TextInputAction.done,
                  validator: (val) {
                    if ((val ?? '').isEmpty) return AppStrings.requiredField;
                    if (val != _newController.text) return AppStrings.passwordMismatch;
                    return null;
                  },
                ),
                const SizedBox(height: 22),
                BrandButton(
                  label: AppStrings.saveChanges,
                  isLoading: _isLoading,
                  onPressed: _submit,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
