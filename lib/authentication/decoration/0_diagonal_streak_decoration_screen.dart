import 'package:flutter/material.dart';

class DiagonalStreakDecorationScreen extends StatelessWidget {
  final Widget child;
  const DiagonalStreakDecorationScreen({Key? key, required this.child})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF81D4FA), // Xanh nhạt dịu mắt (Light Blue)
            Colors.white,
          ],
        ),
      ),
      // Dùng SafeArea để bảo vệ nội dung không bị lẹm vào viền màn hình
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(
              left: 20,
              right: 20,
              top: 20), // Tăng lề 2 bên lên 20 để thoáng hơn
          child: child,
        ),
      ),
    );
  }
}
