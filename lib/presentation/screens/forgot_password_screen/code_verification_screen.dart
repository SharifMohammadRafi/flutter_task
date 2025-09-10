import 'package:flutter/material.dart';
import 'package:flutter_task/core/widgets/custom_text_field.dart';
import 'package:get/get.dart';

import '../../../core/widgets/custom_button.dart';
import '../../controllers/forgot_password_flow_controller.dart';

class CodeVerificationScreen extends StatelessWidget {
  const CodeVerificationScreen({super.key});

  static const Color kTextPrimary = Color(0xFF222222);
  static const Color kTextSecondary = Color(0x8C222222);

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ForgotPasswordFlowController>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Form(
          key: c.formCodeKey,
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
                'Verify code',
                style: TextStyle(
                  fontSize: 28,
                  height: 1.25,
                  fontWeight: FontWeight.w700,
                  color: kTextPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Enter the 6-digit code sent to ${c.emailCtrl.text.isEmpty ? 'your email' : c.emailCtrl.text}.",
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: kTextSecondary,
                ),
              ),
              const SizedBox(height: 24),

              CustomTextField(
                key: ValueKey(c.codeCtrl),
                label: "6-digit code",
                controller: c.codeCtrl,
                validator: c.validateCode,
                maxLength: 6,
                keyboardType: TextInputType.number,
              ),

              const SizedBox(height: 24),

              CustomButton(text: "Verify", onPressed: c.verifyAndFinish),

              const SizedBox(height: 12),
              TextButton(
                onPressed: () {
                  Get.snackbar('Code', 'Verification code resent');
                },
                child: const Text('Resend code'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
