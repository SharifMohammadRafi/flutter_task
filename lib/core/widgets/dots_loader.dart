import 'dart:math' as math;
import 'package:flutter/material.dart';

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
