import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_task/core/routes/app_routes.dart';

class RegisterController extends GetxController {
  final registerFormKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final isLoading = false.obs;

  String? validateName(String? v) {
    if (v == null || v.trim().isEmpty) return 'Please enter your full name';
    if (v.trim().length < 2) return 'Name is too short';
    return null;
  }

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

  Future<void> register() async {
    FocusManager.instance.primaryFocus?.unfocus();

    if (!(registerFormKey.currentState?.validate() ?? false)) return;

    isLoading.value = true;

    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );

    try {
      await Future.delayed(const Duration(seconds: 2));

      if (Get.isDialogOpen ?? false) Get.back();

      _showSuccessDialog();
    } catch (e) {
      if (Get.isDialogOpen ?? false) Get.back();
      _showErrorDialog(e.toString());
    } finally {
      isLoading.value = false;
    }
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
              const SizedBox(height: 8),

              Image.asset("assets/images/Success.png", height: 20),
              const SizedBox(height: 12),
              const Text(
                'Successfully Registered!',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
              ),
              //
              const SizedBox(height: 8),
              const Text(
                'Your account has been registered successfully, now let’s enjoy our features!',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2D6CE5),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {
                    Get.back();
                    Get.offAllNamed(AppRoutes.login);
                  },
                  child: const Text('Continue'),
                ),
              ),
              const SizedBox(height: 8),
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

  void _showErrorDialog(String message) {
    Get.defaultDialog(
      title: 'Registration failed',
      middleText: message,
      textConfirm: 'OK',
      confirmTextColor: Colors.white,
      onConfirm: () => Get.back(),
    );
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
