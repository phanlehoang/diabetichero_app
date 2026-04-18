import 'package:diabetichero_app/authentication/decoration/0_diagonal_streak_decoration_screen.dart';
import 'package:flutter/material.dart';
import '../decoration/2.1_doctor_image_sign_up.dart';
import '2_sign_up_form.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar:
          true, // Cho phép nền gradient tràn lên trên cả khu vực AppBar
      appBar: AppBar(
        backgroundColor: Colors.transparent, // AppBar trong suốt
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF2C3E50)),
          onPressed: () => Navigator.of(context).pop(), // Nút quay lại
        ),
      ),
      body: DiagonalStreakDecorationScreen(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center, // Căn giữa nội dung
          mainAxisAlignment: MainAxisAlignment.start,
          children: const <Widget>[
            SizedBox(
                height:
                    40), // Đẩy content xuống một chút để không đè vào nút Back
            DoctorImageSignUp(),
            SizedBox(height: 20),
            Text(
              "Tạo tài khoản mới",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2C3E50),
              ),
            ),
            SizedBox(height: 30),
            SignUpForm(),
          ],
        ),
      ),
    );
  }
}
