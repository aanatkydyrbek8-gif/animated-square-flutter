import 'dart:math' as math;
import 'package:flutter/material.dart';

void main() => runApp(const AnimatedSquareApp());

class AnimatedSquareApp extends StatelessWidget {
  const AnimatedSquareApp({super.key});

  @override
  Widget build(BuildContext context) => const MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Animated Square',
    home: AnimatedSquarePage(),
  );
}

class AnimatedSquarePage extends StatefulWidget {
  const AnimatedSquarePage({super.key});

  @override
  State<AnimatedSquarePage> createState() => _AnimatedSquarePageState();
}

class _AnimatedSquarePageState extends State<AnimatedSquarePage>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xfffafafa),
    body: LayoutBuilder(
      builder: (context, constraints) {
        final size = math.min(100.0, constraints.maxWidth * 0.25);
        return AnimatedBuilder(
          animation: controller,
          builder: (context, child) {
            final t = Curves.easeInOut.transform(controller.value);
            return Center(
              child: Transform.translate(
                offset: Offset(0, constraints.maxHeight * (0.03 + 0.19 * t)),
                child: Transform.rotate(
                  angle: 2 * math.pi * t,
                  child: Opacity(
                    opacity: 0.22 + 0.78 * t,
                    child: Transform.scale(
                      scale: 0.22 + 0.78 * t,
                      child: child,
                    ),
                  ),
                ),
              ),
            );
          },
          child: SizedBox(
            width: size,
            height: size,
            child: const ColoredBox(color: Color(0xffffab00)),
          ),
        );
      },
    ),
  );
}
