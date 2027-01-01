import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:yexpress_app/Constants/app_colors.dart';
import 'package:yexpress_app/Constants/app_strings.dart';
import 'package:yexpress_app/Controllers/app_state_provider.dart';
import 'package:yexpress_app/CustomWidgets/app_card.dart';
import 'package:yexpress_app/CustomWidgets/attachments_widget.dart';
import 'package:yexpress_app/CustomWidgets/custom_button.dart';
import 'package:yexpress_app/CustomWidgets/custom_text_field.dart';
import 'package:yexpress_app/Utils/custom_toast.dart';

/// شاشة إنشاء طلب تفعيل (`CreateRequestScreen` — `/homeScreen/CreateRequestScreen`).
class CreateRequestScreen extends StatefulWidget {
  const CreateRequestScreen({super.key});

  @override
  State<CreateRequestScreen> createState() => _CreateRequestScreenState();
}

class _CreateRequestScreenState extends State<CreateRequestScreen> {
  final _formKey = GlobalKey<FormState>();
  final _clientNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _activationCodeController = TextEditingController();
  final _dueAmountController = TextEditingController(text: '25000');
  final _paidAmountController = TextEditingController(text: '15000');
  final _noteController = TextEditingController();
  final List<String> _attachments = [];
  bool _isLoading = false;

  @override
  void dispose() {
    _clientNameController.dispose();
    _phoneController.dispose();
    _activationCodeController.dispose();
    _dueAmountController.dispose();
    _paidAmountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _addMockAttachment() {
    final idx = _attachments.length + 1;
    setState(() => _attachments.add('مرفق_تفعيل_$idx.jpg'));
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    setState(() => _isLoading = false);

    final due = double.tryParse(_dueAmountController.text.trim()) ?? 0;
    final paid = double.tryParse(_paidAmountController.text.trim()) ?? 0;

    context.read<AppStateProvider>().addOperation(
          clientName: _clientNameController.text.trim(),
          phone: _phoneController.text.trim(),
          activationCode: _activationCodeController.text.trim(),
          dueAmount: due,
          paidAmount: paid,
          note: _noteController.text.trim(),
          attachments: List<String>.from(_attachments),
        );

    CustomToast.show(context, AppStrings.requestSentSuccess, type: ToastType.success);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.requestAccountActivation)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CustomMainCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'بيانات العميل والتفعيل',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: AppColors.brandPurple,
                            ),
                      ),
                      const SizedBox(height: 14),
                      CustomTextField(
                        controller: _clientNameController,
                        label: AppStrings.clientName,
                        hint: 'مثال: مؤسسة النور للتجارة',
                        prefixIcon: Icons.person_outline_rounded,
                        validator: (val) => (val?.trim().isEmpty ?? true)
                            ? AppStrings.requiredField
                            : null,
                      ),
                      const SizedBox(height: 14),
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
                      const SizedBox(height: 14),
                      CustomTextField(
                        controller: _activationCodeController,
                        label: AppStrings.activationCode,
                        hint: '8 أرقام',
                        prefixIcon: Icons.key_outlined,
                        keyboardType: TextInputType.number,
                        maxLength: 8,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        validator: (val) {
                          final v = val?.trim() ?? '';
                          if (v.isEmpty) return AppStrings.requiredField;
                          if (v.length != 8) {
                            return AppStrings.activationCodeLengthValidation;
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                CustomMainCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'المبالغ المالية والملاحظات',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: AppColors.brandPurple,
                            ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: CustomTextField(
                              controller: _dueAmountController,
                              label: AppStrings.dueAmount,
                              hint: '0',
                              prefixIcon: Icons.account_balance_wallet_outlined,
                              keyboardType: TextInputType.number,
                              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                              validator: (val) => (val?.trim().isEmpty ?? true)
                                  ? AppStrings.requiredField
                                  : null,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: CustomTextField(
                              controller: _paidAmountController,
                              label: AppStrings.paidAmount,
                              hint: '0',
                              prefixIcon: Icons.payments_outlined,
                              keyboardType: TextInputType.number,
                              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                              validator: (val) => (val?.trim().isEmpty ?? true)
                                  ? AppStrings.requiredField
                                  : null,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      CustomTextField(
                        controller: _noteController,
                        label: AppStrings.yourNote,
                        hint: 'أضف أي ملاحظة اختيارية...',
                        prefixIcon: Icons.note_alt_outlined,
                        maxLines: 3,
                        textInputAction: TextInputAction.done,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                CustomMainCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppStrings.attachFile,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: AppColors.brandPurple,
                            ),
                      ),
                      const SizedBox(height: 12),
                      AttachmentsWidget(
                        attachments: _attachments,
                        onAddMockAttachment: _addMockAttachment,
                        onRemoveAttachment: (f) => setState(() => _attachments.remove(f)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                BrandButton(
                  label: AppStrings.activateAccount,
                  icon: Icons.send_rounded,
                  isSecondary: true,
                  isLoading: _isLoading,
                  onPressed: _submit,
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
