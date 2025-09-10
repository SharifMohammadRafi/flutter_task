import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/register_controller.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/custom_button.dart';

class RegisterScreen extends StatelessWidget {
  final RegisterController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: controller.registerFormKey,
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: ListView(
            children: [
              SizedBox(height: 64),
              Text(
                "Register",
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                textAlign: TextAlign.left,
              ),
              SizedBox(height: 32),
              CustomTextField(
                label: "Full Name",
                controller: controller.nameController,
                validator: controller.validateName,
              ),
              SizedBox(height: 16),
              CustomTextField(
                label: "Email",
                controller: controller.emailController,
                validator: controller.validateEmail,
              ),
              SizedBox(height: 16),
              CustomTextField(
                label: "Password",
                controller: controller.passwordController,
                obscureText: true,
                validator: controller.validatePassword,
              ),
              SizedBox(height: 24),
              CustomButton(text: "Register", onPressed: controller.register),
              TextButton(
                onPressed: () => Get.toNamed('/login'),
                child: Text("Already have an account? Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
