import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_task/core/routes/app_routes.dart';

class LocationController extends GetxController {
  var locationGranted = false.obs;

  Future<void> requestLocationPermission() async {
    var status = await Permission.location.request();

    if (status.isGranted) {
      locationGranted.value = true;
      Get.offNamed(AppRoutes.language);
    } else if (status.isDenied) {
      Get.snackbar("Permission Denied", "Location permission is required");
    } else if (status.isPermanentlyDenied) {
      openAppSettings();
    }
  }
}
