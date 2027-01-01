import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:yexpress_app/Constants/app_colors.dart';
import 'package:yexpress_app/Constants/app_strings.dart';
import 'package:yexpress_app/Controllers/app_state_provider.dart';
import 'package:yexpress_app/CustomWidgets/app_card.dart';
import 'package:yexpress_app/CustomWidgets/custom_button.dart';
import 'package:yexpress_app/Utils/custom_toast.dart';
import 'package:yexpress_app/Utils/routing_manager.dart';

/// شاشة إدخال رمز التحقق (`OTPScreen` — `/SignInScreen/OTPScreen`).
class OTPScreen extends StatefulWidget {
  const OTPScreen({super.key, this.isPasswordReset = false});

  final bool isPasswordReset;

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  final _controllers = List.generate(6, (_) => TextEditingController());
  final _focusNodes = List.generate(6, (_) => FocusNode());
  int _secondsLeft = 60;
  Timer? _timer;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _secondsLeft = 60);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_secondsLeft <= 1) {
        timer.cancel();
        setState(() => _secondsLeft = 0);
      } else {
        setState(() => _secondsLeft--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (final c in _controllers) {
      c.dispose();
    }
    for (final n in _focusNodes) {
      n.dispose();
    }
    super.dispose();
  }

  String get _code => _controllers.map((c) => c.text).join();

  Future<void> _verify() async {
    if (_code.length != 6) {
      CustomToast.show(context, AppStrings.otpLengthValidation, type: ToastType.warning);
      return;
    }
    setState(() => _isLoading = true);
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    setState(() => _isLoading = false);

    if (widget.isPasswordReset) {
      context.push(AppRoutes.resetPassword);
    } else {
      final phone = context.read<AppStateProvider>().pendingPhone;
      context.read<AppStateProvider>().login(phone);
      CustomToast.show(context, AppStrings.loginSuccess, type: ToastType.success);
      context.go(AppRoutes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    final phone = context.watch<AppStateProvider>().pendingPhone;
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
                  color: AppColors.purpleLight,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.mark_email_read_outlined,
                  size: 40,
                  color: AppColors.brandPurple,
                ),
              ),
              const SizedBox(height: 18),
              Text(
                AppStrings.enterOtp,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                '${AppStrings.otpSentMessage}\n$phone',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 24),
              CustomMainCard(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // خانات رمز OTP من اليسار لليمين للأرقام
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: List.generate(6, (index) {
                          return SizedBox(
                            width: 44,
                            height: 54,
                            child: TextField(
                              controller: _controllers[index],
                              focusNode: _focusNodes[index],
                              textAlign: TextAlign.center,
                              keyboardType: TextInputType.number,
                              maxLength: 1,
                              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                              style: const TextStyle(
                                fontFamily: 'Tajawal',
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: AppColors.brandPurple,
                              ),
                              decoration: InputDecoration(
                                counterText: '',
                                contentPadding: EdgeInsets.zero,
                                filled: true,
                                fillColor: AppColors.background,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(color: AppColors.border),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(
                                    color: AppColors.primaryOrange,
                                    width: 1.8,
                                  ),
                                ),
                              ),
                              onChanged: (value) {
                                if (value.isNotEmpty && index < 5) {
                                  _focusNodes[index + 1].requestFocus();
                                } else if (value.isEmpty && index > 0) {
                                  _focusNodes[index - 1].requestFocus();
                                }
                              },
                            ),
                          );
                        }),
                      ),
                    ),
                    const SizedBox(height: 20),
                    BrandButton(
                      label: AppStrings.verify,
                      isLoading: _isLoading,
                      onPressed: _verify,
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () {
                        const demo = '123456';
                        for (var i = 0; i < 6; i++) {
                          _controllers[i].text = demo[i];
                        }
                        setState(() {});
                      },
                      style: TextButton.styleFrom(foregroundColor: AppColors.brandPurple),
                      child: const Text('تعبئة رمز تجريبي (123456)'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    AppStrings.didntReceiveOtp,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(width: 6),
                  if (_secondsLeft > 0)
                    Text(
                      '00:${_secondsLeft.toString().padLeft(2, '0')}',
                      style: const TextStyle(
                        fontFamily: 'Tajawal',
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryOrange,
                      ),
                    )
                  else
                    TextButton(
                      onPressed: () {
                        _startTimer();
                        CustomToast.show(
                          context,
                          AppStrings.otpResentMessage,
                          type: ToastType.info,
                        );
                      },
                      child: const Text(AppStrings.resend),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
