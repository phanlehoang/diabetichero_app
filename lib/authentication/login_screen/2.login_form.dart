import 'package:diabetichero_app/data/models/manager/doctor/current_doctor.dart';
import 'package:diabetichero_app/logic/status_cubit/navigator_bar_cubit.dart';
import 'package:diabetichero_app/presentation/screens/0_home_screens/0_home_screen.dart';
import 'package:diabetichero_app/presentation/screens/3_setting_screens/setting_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_bloc/flutter_form_bloc.dart';

import '../../presentation/widgets/status/loading_dialog.dart';
import '../../presentation/widgets/status/show_toast.dart';
import '4_button_to_sign_up.dart';
import '3.nice_login_button.dart';
import '5_button_to_forget_password.dart';
import '2.1.login_form_bloc.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    // SỬA LỖI LOGIC: Bọc BlocProvider ở ngoài cùng để giữ trạng thái an toàn
    return BlocProvider<LoginFormBloc>(
      create: (context) => LoginFormBloc(),
      child: Builder(builder: (context) {
        final loginFormBloc = context.read<LoginFormBloc>();

        return FormBlocListener<LoginFormBloc, String, String>(
          onSubmitting: (context, state) {
            FocusScope.of(context)
                .unfocus(); // Tự động ẩn bàn phím khi bấm đăng nhập
            LoadingDialog.show(context);
          },
          onSuccess: (context, state) async {
            LoadingDialog.hide(context);
            showToast('Đăng nhập thành công');
            //navigate to home screen
            await context.read<BottomNavigatorBarCubit>().update(0);
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const HomeScreen()),
            );
          },
          onFailure: (context, state) {
            LoadingDialog.hide(context);
            showToast(state.failureResponse ?? 'Đăng nhập thất bại');
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: 20), // Thêm padding 2 bên cho form
            child: Column(
              children: <Widget>[
                const SizedBox(height: 10),
                TextFieldBlocBuilder(
                  textFieldBloc: loginFormBloc.email,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: 'Email',
                    prefixIcon: const Icon(Icons.email_outlined),
                    // Đồng bộ giao diện bo góc với trang Quên mật khẩu
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
                const SizedBox(height: 15), // Khoảng cách giữa 2 ô nhập
                TextFieldBlocBuilder(
                  textFieldBloc: loginFormBloc.password,
                  suffixButton: SuffixButton.obscureText,
                  decoration: InputDecoration(
                    labelText: 'Mật khẩu',
                    prefixIcon: const Icon(Icons.lock_outline),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
                const SizedBox(height: 25), // Khoảng cách trước nút bấm
                NiceLoginButton(
                  onPressed: loginFormBloc.submit,
                ),
                const SizedBox(height: 25),
                // Tối ưu UI cho cụm nút phụ trợ
                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween, // Đẩy 2 nút ra 2 góc
                  children: const [
                    ButtonToSignUp(),
                    ButtonToForgetPassword(),
                  ],
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
