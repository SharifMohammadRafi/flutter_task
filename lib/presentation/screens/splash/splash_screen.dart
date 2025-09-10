// ignore_for_file: deprecated_member_use

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/splash_controller.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final SplashController controller = Get.find<SplashController>();
  late final AnimationController _loaderCtrl;

  static const Color kPrimaryBlue = Color(0xFF2D6CE5);
  static const EdgeInsets kHorizontalPadding = EdgeInsets.symmetric(
    horizontal: 24,
  );

  @override
  void initState() {
    super.initState();
    _loaderCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _loaderCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: kHorizontalPadding,
          child: Column(
            children: [
              const SizedBox(height: 56),
              _Illustration(primary: kPrimaryBlue),
              const SizedBox(height: 24),
              const Text(
                'Theory test in my language',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  height: 1.2,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF222222),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'I must write the real test will be in English language and this app just helps you to understand the materials in your language',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: const Color(0xFF222222).withOpacity(0.55),
                ),
              ),
              const Spacer(),
              DotsLoader(
                controller: _loaderCtrl,
                color: kPrimaryBlue,
                size: 36,
                dotSize: 8,
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _Illustration extends StatelessWidget {
  final Color primary;
  const _Illustration({required this.primary});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(Icons.directions_car_filled_rounded, size: 96, color: primary),

          Positioned(
            top: 8,
            left: MediaQuery.of(context).size.width * 0.28,
            child: Icon(
              Icons.cloud_outlined,
              size: 28,
              color: primary.withOpacity(0.9),
            ),
          ),
          Positioned(
            top: 8,
            right: MediaQuery.of(context).size.width * 0.28,
            child: Icon(
              Icons.cloud_outlined,
              size: 28,
              color: primary.withOpacity(0.9),
            ),
          ),

          Positioned(
            bottom: 8,
            child: Row(
              children: [
                _dash(22, 4, primary.withOpacity(0.9)),
                const SizedBox(width: 8),
                _dash(14, 4, primary.withOpacity(0.7)),
                const SizedBox(width: 8),
                _dash(22, 4, primary.withOpacity(0.9)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _dash(double w, double h, Color c) {
    return Container(
      width: w,
      height: h,
      decoration: BoxDecoration(
        color: c,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

class DotsLoader extends StatelessWidget {
  final AnimationController controller;
  final Color color;
  final double size;
  final double dotSize;

  const DotsLoader({
    super.key,
    required this.controller,
    required this.color,
    this.size = 36,
    this.dotSize = 8,
  });

  @override
  Widget build(BuildContext context) {
    final opacities = <double>[1.0, 0.85, 0.7, 0.55, 0.4, 0.25, 0.15, 0.08];
    final radius = size / 2;

    return SizedBox(
      width: size,
      height: size,
      child: RotationTransition(
        turns: controller,
        child: Stack(
          children: List.generate(8, (i) {
            final angle = 2 * math.pi * i / 8;
            final dx =
                radius + (radius - dotSize / 2) * math.cos(angle) - dotSize / 2;
            final dy =
                radius + (radius - dotSize / 2) * math.sin(angle) - dotSize / 2;

            return Positioned(
              left: dx,
              top: dy,
              child: Opacity(
                opacity: opacities[i],
                child: Container(
                  width: dotSize,
                  height: dotSize,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
