import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_task/core/routes/app_routes.dart';

class OnboardingController extends GetxController {
  final PageController pageController = PageController();
  final RxInt currentPage = 0.obs;

  final int totalPages = 2;

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  void next() {
    final nextIndex = currentPage.value + 1;
    if (nextIndex < totalPages && pageController.hasClients) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    }
  }

  void getStarted() {
    Get.offAllNamed(AppRoutes.login);
  }

  void back() {
    if (currentPage.value > 0 && pageController.hasClients) {
      pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    }
  }

  void skipToLast() {
    if (pageController.hasClients) {
      pageController.animateToPage(
        totalPages - 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    }
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
