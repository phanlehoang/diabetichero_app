import 'package:flutter/material.dart';

class WelcomeBackWidget extends StatelessWidget {
  const WelcomeBackWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(bottom: 20),
      child: Text(
        "Chào mừng đến với phòng khám của bạn!",
        textAlign: TextAlign.center, // Căn giữa giúp UI cân đối hơn
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Color(
              0xFF2C3E50), // Dùng màu xanh đen/xám đậm thay vì đen tuyền (Colors.black) sẽ sang trọng hơn
          fontSize: 26,
          height: 1.3, // Thêm khoảng cách dòng (line-height) cho dễ đọc
        ),
      ),
    );
  }
}
