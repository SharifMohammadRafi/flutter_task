import 'package:flutter/material.dart';
import 'package:flutter_task/core/constants/app_colors.dart';
import 'package:get/get.dart';
import '../../controllers/onboarding_controller.dart';
import '../../../core/widgets/custom_button.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  static const Color kPrimaryBlue = AppColors.primary;
  static const Color kTextPrimary = AppColors.textPrimary;
  static const Color kTextSecondary = AppColors.textSecondary;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<OnboardingController>();
    final pages = <_PageData>[
      _PageData(
        title: 'Best online courses in the world',
        subtitle:
            'Now you can learn anywhere, anytime, even if there is no internet access!',
        assetPath: 'assets/images/stop.png',
        fallbackIcon: Icons.school_rounded,
        buttonText: 'Next',
      ),
      _PageData(
        title: 'Explore your new skill today',
        subtitle:
            'Our platform is designed to help you explore new skills. Let’s learn & grow with Eduline!',
        assetPath: 'assets/images/warning.png',
        fallbackIcon: Icons.workspace_premium_rounded,
        buttonText: 'Get started',
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: controller.pageController,
                  itemCount: pages.length,
                  onPageChanged: controller.onPageChanged,
                  itemBuilder: (context, index) {
                    final p = pages[index];
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 24),
                        _Illustration(
                          assetPath: p.assetPath,
                          fallbackIcon: p.fallbackIcon,
                          color: kPrimaryBlue,
                        ),
                        const SizedBox(height: 80),
                        Text(
                          p.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 24,
                            height: 1.25,
                            fontWeight: FontWeight.bold,
                            color: kTextPrimary,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          p.subtitle,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 14,
                            height: 1.5,
                            color: kTextSecondary,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),
              Obx(() {
                final idx = controller.currentPage.value;
                return _PageDots(
                  count: pages.length,
                  index: idx,
                  activeColor: kPrimaryBlue,
                  inactiveColor: const Color(0xFFE5E7EB),
                );
              }),
              const SizedBox(height: 16),
              Obx(() {
                final isLast = controller.currentPage.value == pages.length - 1;
                return CustomButton(
                  text: isLast ? 'Get started' : 'Next',
                  onPressed:
                      () =>
                          isLast ? controller.getStarted() : controller.next(),
                );
              }),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _PageData {
  final String title;
  final String subtitle;
  final String assetPath;
  final IconData fallbackIcon;
  final String buttonText;

  _PageData({
    required this.title,
    required this.subtitle,
    required this.assetPath,
    required this.fallbackIcon,
    required this.buttonText,
  });
}

class _Illustration extends StatelessWidget {
  final String assetPath;
  final IconData fallbackIcon;
  final Color color;

  const _Illustration({
    required this.assetPath,
    required this.fallbackIcon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final isShort = MediaQuery.of(context).size.height < 700;
    final double h = isShort ? 220 : 260;

    return SizedBox(
      height: h,
      child: Center(
        child: Image.asset(
          assetPath,
          height: h,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) {
            return Icon(fallbackIcon, size: h * 0.5, color: color);
          },
        ),
      ),
    );
  }
}

class _PageDots extends StatelessWidget {
  final int count;
  final int index;
  final Color activeColor;
  final Color inactiveColor;

  const _PageDots({
    required this.count,
    required this.index,
    required this.activeColor,
    required this.inactiveColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final active = i == index;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: active ? 20 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: active ? activeColor : inactiveColor,
            borderRadius: BorderRadius.circular(8),
          ),
        );
      }),
    );
  }
}
