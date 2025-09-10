import 'package:get/get.dart';
import 'package:flutter_task/presentation/controllers/forgot_password_flow_controller.dart';

class ForgotPasswordFlowBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<ForgotPasswordFlowController>()) {
      Get.put(ForgotPasswordFlowController(), permanent: true);
    }
  }
}
