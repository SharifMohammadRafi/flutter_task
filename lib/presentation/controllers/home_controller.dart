import 'package:get/get.dart';
import '../../core/routes/app_routes.dart';

class HomeController extends GetxController {
  final userName = "John Doe".obs;

  void logout() {
    Get.offAllNamed(AppRoutes.login);
  }
}
