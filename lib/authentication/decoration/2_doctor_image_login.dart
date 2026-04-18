import 'package:flutter/material.dart';

class DoctorAvatar extends StatelessWidget {
  final double size;
  final EdgeInsetsGeometry padding;

  const DoctorAvatar({
    Key? key,
    this.size = 80, // Kích thước mặc định
    this.padding = const EdgeInsets.only(bottom: 30),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Container(
        width: size,
        height: size,
        padding:
            EdgeInsets.all(size * 0.1), // Padding linh hoạt theo kích thước
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Color(0xFFDBE4E2), // Đồng nhất màu nền xám xanh nhạt
        ),
        child: FittedBox(
          child: Image.asset('assets/images/icon_doctor.png'),
        ),
      ),
    );
  }
}
