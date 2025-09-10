import 'package:flutter/material.dart';
import 'package:flutter_task/presentation/controllers/location_controller.dart';
import 'package:get/get.dart';

class HomeScreen extends GetView<LocationController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/Maps.png", height: 180),
            const SizedBox(height: 32),
            const Text(
              "Enable Location",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "Kindly allow us to access your location to provide you with suggestions for nearby salons",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                backgroundColor: Colors.blue,
              ),
              onPressed: () {
                controller.requestLocationPermission();
              },
              child: const Text("Enable"),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () => Get.offNamed('/language'),
              child: const Text("Skip, Not Now"),
            ),
          ],
        ),
      ),
    );
  }
}
