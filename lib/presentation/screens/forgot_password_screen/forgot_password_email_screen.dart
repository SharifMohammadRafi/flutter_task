import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/forgot_password_flow_controller.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/custom_button.dart';

class ForgotPasswordEmailScreen extends StatelessWidget {
  const ForgotPasswordEmailScreen({super.key});

  static const Color kTextPrimary = Color(0xFF222222);
  static const Color kTextSecondary = Color(0x8C222222);

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ForgotPasswordFlowController>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Form(
          key: c.formEmailKey,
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
                'Forgot Password',
                style: TextStyle(
                  fontSize: 28,
                  height: 1.25,
                  fontWeight: FontWeight.w700,
                  color: kTextPrimary,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Enter your email address and we'll send you a verification code.",
                style: TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: kTextSecondary,
                ),
              ),
              const SizedBox(height: 24),

              CustomTextField(
                key: ValueKey(c.emailCtrl),
                label: "Email",
                controller: c.emailCtrl,
                validator: c.validateEmail,
              ),
              const SizedBox(height: 24),

              CustomButton(text: "Continue", onPressed: c.submitEmail),
            ],
          ),
        ),
      ),
    );
  }
}
