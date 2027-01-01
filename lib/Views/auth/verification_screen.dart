import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:yexpress_app/Constants/app_colors.dart';
import 'package:yexpress_app/Constants/app_strings.dart';
import 'package:yexpress_app/Controllers/app_state_provider.dart';
import 'package:yexpress_app/CustomWidgets/app_card.dart';
import 'package:yexpress_app/CustomWidgets/custom_button.dart';
import 'package:yexpress_app/CustomWidgets/custom_text_field.dart';
import 'package:yexpress_app/Utils/custom_toast.dart';
import 'package:yexpress_app/Utils/routing_manager.dart';

/// شاشة التحقق من رقم الهاتف (`VerificationScreen` — `/SignInScreen/VerificationScreen`).
class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _phoneController;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _phoneController = TextEditingController(
      text: context.read<AppStateProvider>().pendingPhone,
    );
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _sendOtp() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    setState(() => _isLoading = false);

    context.read<AppStateProvider>().setPendingPhone(_phoneController.text.trim());
    CustomToast.show(context, AppStrings.otpSentMessage, type: ToastType.success);
    context.push(AppRoutes.otp, extra: true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.verification)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 16),
              Container(
                width: 84,
                height: 84,
                decoration: const BoxDecoration(
                  color: AppColors.orangeLight,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.phonelink_lock_rounded,
                  size: 40,
                  color: AppColors.primaryOrange,
                ),
              ),
              const SizedBox(height: 18),
              Text(
                AppStrings.enterPhoneForOtp,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                'سيتم إرسال رمز تحقق مكون من 6 أرقام إلى رقم الهاتف المسجل',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 24),
              CustomMainCard(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      CustomTextField(
                        controller: _phoneController,
                        label: AppStrings.phoneNumber,
                        hint: AppStrings.enterPhone,
                        prefixIcon: Icons.phone_android_rounded,
                        keyboardType: TextInputType.phone,
                        maxLength: 9,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        textInputAction: TextInputAction.done,
                        validator: (val) {
                          final v = val?.trim() ?? '';
                          if (v.isEmpty) return AppStrings.requiredField;
                          if (v.length != 9) return AppStrings.phoneLengthValidation;
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      BrandButton(
                        label: AppStrings.continueText,
                        isSecondary: true,
                        isLoading: _isLoading,
                        onPressed: _sendOtp,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
