import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_task/core/routes/app_routes.dart';

class ForgotPasswordFlowController extends GetxController {
  // Form keys for each step
  final formEmailKey = GlobalKey<FormState>();
  final formPasswordKey = GlobalKey<FormState>();
  final formCodeKey = GlobalKey<FormState>();

  // Text controllers
  final emailCtrl = TextEditingController();
  final newPasswordCtrl = TextEditingController();
  final confirmPasswordCtrl = TextEditingController();
  final codeCtrl = TextEditingController();

  // UI state
  final obscureNew = true.obs;
  final obscureConfirm = true.obs;
  final isLoading = false.obs;

  // Validators
  String? validateEmail(String? v) {
    if (v == null || v.trim().isEmpty) return 'Please enter your email';
    if (!GetUtils.isEmail(v.trim())) return 'Enter a valid email';
    return null;
  }

  String? validatePassword(String? v) {
    if (v == null || v.isEmpty) return 'Please create a password';
    if (v.length < 6) return 'Use at least 6 characters';
    return null;
  }

  String? validateConfirm(String? v) {
    if (v == null || v.isEmpty) return 'Please confirm your password';
    if (v != newPasswordCtrl.text) return 'Passwords do not match';
    return null;
  }

  String? validateCode(String? v) {
    final code = v?.trim() ?? '';
    if (code.isEmpty) return 'Enter the verification code';
    if (code.length != 6) return 'Enter the 6-digit code';
    return null;
  }

  Future<void> submitEmail() async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!(formEmailKey.currentState?.validate() ?? false)) return;

    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );
    try {
      await Future.delayed(const Duration(milliseconds: 800));
      if (Get.isDialogOpen ?? false) Get.back();
      Get.offNamed(AppRoutes.resetPassword);
    } finally {}
  }

  Future<void> submitNewPassword() async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!(formPasswordKey.currentState?.validate() ?? false)) return;
    Get.offNamed(AppRoutes.verifyCode); // replace step
  }

  Future<void> verifyAndFinish() async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!(formCodeKey.currentState?.validate() ?? false)) return;

    isLoading.value = true;
    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );

    try {
      await Future.delayed(const Duration(seconds: 1));

      if (Get.isDialogOpen ?? false) Get.back();
      _showSuccessDialog();
    } catch (e) {
      if (Get.isDialogOpen ?? false) Get.back();
      Get.defaultDialog(
        title: 'Verification failed',
        middleText: e.toString(),
        textConfirm: 'OK',
        confirmTextColor: Colors.white,
        onConfirm: () => Get.back(),
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> resendCode() async {
    await Future.delayed(const Duration(milliseconds: 600));
    Get.snackbar(
      'Code sent',
      'We’ve resent the verification code',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void _showSuccessDialog() {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.check_circle_rounded,
                color: Color(0xFF22C55E),
                size: 72,
              ),
              const SizedBox(height: 12),
              const Text(
                'Password reset successful',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              const Text(
                'Your password has been updated. You can now log in with your new password.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    FocusManager.instance.primaryFocus?.unfocus();

                    if (Get.isDialogOpen ?? false) Get.back();

                    Get.offAllNamed(AppRoutes.login);

                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (Get.isRegistered<ForgotPasswordFlowController>()) {
                        Get.delete<ForgotPasswordFlowController>(force: true);
                      }
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2D6CE5),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text('Continue'),
                ),
              ),
              TextButton(
                onPressed: () => Get.back(),
                child: const Text('Close'),
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  // Toggles
  void toggleNew() => obscureNew.toggle();
  void toggleConfirm() => obscureConfirm.toggle();

  @override
  void onClose() {
    emailCtrl.dispose();
    newPasswordCtrl.dispose();
    confirmPasswordCtrl.dispose();
    codeCtrl.dispose();
    super.onClose();
  }
}
