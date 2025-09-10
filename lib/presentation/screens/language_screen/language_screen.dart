import 'package:flutter/material.dart';
import 'package:flutter_task/presentation/controllers/language_controller.dart';
import 'package:get/get.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LanguageController controller = Get.find();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        shadowColor: Colors.transparent,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {
            Get.offNamed('/home');
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              "What is Your Mother Language",
              style: TextStyle(
                color: Colors.black,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            const Text(
              "Discover what is a podcast description and podcast summary.",
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            SizedBox(height: 20),

            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: controller.languages.length,
                itemBuilder: (context, index) {
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: Image.asset(
                        controller.flags[index],
                        width: 32,
                        height: 32,
                        fit: BoxFit.cover,
                      ),
                      title: Text(controller.languages[index]),
                      trailing: Obx(() {
                        final isSelected =
                            controller.selectedIndex.value == index;
                        return ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            backgroundColor:
                                isSelected ? Colors.blue : Colors.grey.shade200,
                          ),
                          onPressed: () => controller.selectLanguage(index),
                          child: Text(
                            isSelected ? "Selected" : "Select",
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.black,
                            ),
                          ),
                        );
                      }),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                backgroundColor: Colors.blue,
              ),
              onPressed: () {
                Get.snackbar(
                  "Language Selected",
                  "You selected ${controller.selectedLanguage}",
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.white,
                  colorText: Colors.black,
                );
              },
              child: const Text("Continue"),
            ),
          ],
        ),
      ),
    );
  }
}
