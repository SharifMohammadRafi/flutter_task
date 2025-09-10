import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/forgot_password_flow_controller.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/custom_button.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  static const Color kTextPrimary = Color(0xFF222222);
  static const Color kTextSecondary = Color(0x8C222222);

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ForgotPasswordFlowController>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Form(
          key: c.formPasswordKey,
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            children: [
              IconButton(
                onPressed: () => Get.back(),
                icon: const Icon(Icons.arrow_back_ios_new_rounded),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              const SizedBox(height: 8),
              const Text(
                'Create new password',
                style: TextStyle(
                  fontSize: 28,
                  height: 1.25,
                  fontWeight: FontWeight.w700,
                  color: kTextPrimary,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Set a new password for your account.",
                style: TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: kTextSecondary,
                ),
              ),
              const SizedBox(height: 24),

              // New password
              Obx(() {
                return CustomTextField(
                  key: ValueKey(c.newPasswordCtrl),
                  label: "New password",
                  controller: c.newPasswordCtrl,
                  validator: c.validatePassword,
                  obscureText: c.obscureNew.value,
                );
              }),
              const SizedBox(height: 16),

              // Confirm password
              Obx(() {
                return CustomTextField(
                  key: ValueKey(c.confirmPasswordCtrl),
                  label: "Confirm password",
                  controller: c.confirmPasswordCtrl,
                  validator: c.validateConfirm,
                  obscureText: c.obscureConfirm.value,
                );
              }),
              const SizedBox(height: 24),

              Row(
                children: [
                  TextButton(
                    onPressed: c.toggleNew,
                    child: const Text('Show/Hide new'),
                  ),
                  TextButton(
                    onPressed: c.toggleConfirm,
                    child: const Text('Show/Hide confirm'),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              CustomButton(text: "Submit", onPressed: c.submitNewPassword),
            ],
          ),
        ),
      ),
    );
  }
}
