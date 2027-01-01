import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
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

/// شاشة تسجيل الدخول (`SignInScreen` — المسار `/SignInScreen`).
class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController(text: '777123456');
  final _passwordController = TextEditingController(text: 'Pass1234');
  bool _isLoading = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    await Future<void>.delayed(const Duration(milliseconds: 550));
    if (!mounted) return;
    setState(() => _isLoading = false);

    final phone = _phoneController.text.trim();
    context.read<AppStateProvider>().login(phone);
    CustomToast.show(context, AppStrings.loginSuccess, type: ToastType.success);
    context.go(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: 96,
                      height: 96,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.brandPurple.withValues(alpha: 0.08),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: SvgPicture.asset('assets/images/logo.svg'),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    AppStrings.signIn,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: AppColors.brandPurple,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'أهلاً بك في تطبيق ${AppStrings.appName}',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 24),
                  CustomMainCard(
                    padding: const EdgeInsets.all(20),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          CustomTextField(
                            controller: _phoneController,
                            label: AppStrings.phoneNumber,
                            hint: AppStrings.enterPhone,
                            prefixIcon: Icons.phone_android_rounded,
                            keyboardType: TextInputType.phone,
                            maxLength: 9,
                            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                            validator: (val) {
                              final v = val?.trim() ?? '';
                              if (v.isEmpty) return AppStrings.requiredField;
                              if (v.length != 9) return AppStrings.phoneLengthValidation;
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),
                          CustomTextField(
                            controller: _passwordController,
                            label: AppStrings.password,
                            hint: '••••••••',
                            prefixIcon: Icons.lock_outline_rounded,
                            isPassword: true,
                            textInputAction: TextInputAction.done,
                            validator: (val) {
                              final v = val ?? '';
                              if (v.isEmpty) return AppStrings.requiredField;
                              if (v.length < 8) return AppStrings.passwordLengthValidation;
                              if (!RegExp(r'\d').hasMatch(v)) {
                                return AppStrings.passwordDigitValidation;
                              }
                              if (!RegExp(r'[A-Za-z\u0600-\u06FF]').hasMatch(v)) {
                                return AppStrings.passwordLetterValidation;
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 6),
                          Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: TextButton(
                              onPressed: () {
                                context
                                    .read<AppStateProvider>()
                                    .setPendingPhone(_phoneController.text.trim());
                                context.push(AppRoutes.verification);
                              },
                              child: const Text(AppStrings.forgotPassword),
                            ),
                          ),
                          const SizedBox(height: 8),
                          BrandButton(
                            label: AppStrings.signIn,
                            icon: Icons.login_rounded,
                            isLoading: _isLoading,
                            onPressed: _submit,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  // وصول سريع لتجربة مسار التحقق/OTP المؤقت
                  TextButton.icon(
                    onPressed: () {
                      context
                          .read<AppStateProvider>()
                          .setPendingPhone(_phoneController.text.trim());
                      context.push(AppRoutes.otp);
                    },
                    icon: const Icon(Icons.verified_user_outlined, size: 18),
                    label: const Text('تجربة شاشة رمز التحقق (OTP)'),
                    style: TextButton.styleFrom(foregroundColor: AppColors.brandPurple),
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: Text(
                      'بيانات الدخول المعبأة تجريبية (Mock Data)',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
