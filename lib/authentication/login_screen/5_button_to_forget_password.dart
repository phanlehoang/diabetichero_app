import 'package:diabetichero_app/authentication/forget_password_screen/forget_password_screen.dart';
import 'package:flutter/material.dart';

class ButtonToForgetPassword extends StatelessWidget {
  const ButtonToForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => const ForgetPasswordScreen()));
      },
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: const <Widget>[
            Icon(Icons.lock_reset_outlined,
                size: 20,
                color:
                    Color(0xFF2C3E50)), // Đổi sang icon liên quan đến mật khẩu
            SizedBox(width: 5),
            Text(
              "Quên mật khẩu?",
              style: TextStyle(
                fontSize: 15,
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
