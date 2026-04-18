import 'package:diabetichero_app/authentication/sign_up_screen/1_sign_up_screen.dart';
import 'package:flutter/material.dart';

class ButtonToSignUp extends StatelessWidget {
  const ButtonToSignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => const SignUpScreen()));
      },
      borderRadius: BorderRadius.circular(
          8), // Hiệu ứng ripple (sóng sánh) khi bấm sẽ gọn gàng hơn
      child: Padding(
        padding: const EdgeInsets.all(
            8.0), // Tăng vùng bấm (touch target) giúp UX tốt hơn
        child: Row(
          children: const <Widget>[
            Icon(Icons.person_add_alt_1_outlined,
                size: 20, color: Color(0xFF2C3E50)), // Đổi icon phù hợp
            SizedBox(width: 5),
            Text(
              "Đăng ký",
              style: TextStyle(
                fontSize: 15, // Giảm kích thước
                color: Color(0xFF2C3E50),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
