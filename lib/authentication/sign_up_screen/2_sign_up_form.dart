import 'package:diabetichero_app/authentication/sign_up_screen/sign_up_form_bloc.dart';
import 'package:diabetichero_app/presentation/widgets/nice_widgets/0.1_nice_internet_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_bloc/flutter_form_bloc.dart';

import '../../presentation/widgets/nice_widgets/2_nice_button.dart';
import '../../presentation/widgets/status/loading_dialog.dart';
import '../../presentation/widgets/status/show_toast.dart';

class SignUpForm extends StatelessWidget {
  const SignUpForm({super.key});

  @override
  Widget build(BuildContext context) {
    // SỬA LỖI LOGIC: Bọc BlocProvider bên ngoài
    return BlocProvider<SignUpFormBloc>(
      create: (context) => SignUpFormBloc(),
      child: Builder(builder: (context) {
        final signUpFormBloc = context.read<SignUpFormBloc>();

        return NiceInternetScreen(
          child: FormBlocListener<SignUpFormBloc, String, String>(
            onSubmitting: (context, state) {
              FocusScope.of(context).unfocus(); // Ẩn bàn phím khi đăng ký
              LoadingDialog.show(context);
            },
            onSuccess: (context, state) {
              LoadingDialog.hide(context);
              showToast('Đăng ký thành công! Vui lòng đăng nhập.');
              Navigator.pop(context); // Tự động quay về trang Đăng nhập
            },
            onFailure: (context, state) {
              LoadingDialog.hide(context);
              showToast(state.failureResponse ?? 'Đăng ký thất bại');
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: <Widget>[
                  TextFieldBlocBuilder(
                    textFieldBloc: signUpFormBloc.fullName,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      labelText: 'Họ và tên',
                      prefixIcon: const Icon(Icons.person_outline),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15)),
                    ),
                  ),
                  const SizedBox(height: 15),
                  TextFieldBlocBuilder(
                    textFieldBloc: signUpFormBloc.email,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      prefixIcon: const Icon(Icons.email_outlined),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15)),
                    ),
                  ),
                  const SizedBox(height: 15),
                  TextFieldBlocBuilder(
                    textFieldBloc: signUpFormBloc.password,
                    suffixButton: SuffixButton.obscureText,
                    decoration: InputDecoration(
                      labelText: 'Mật khẩu',
                      prefixIcon: const Icon(Icons.lock_outline),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15)),
                    ),
                  ),
                  const SizedBox(height: 15),
                  TextFieldBlocBuilder(
                    textFieldBloc: signUpFormBloc.confirmPassword,
                    suffixButton: SuffixButton.obscureText,
                    decoration: InputDecoration(
                      labelText: 'Xác nhận mật khẩu',
                      prefixIcon: const Icon(Icons.lock_reset_outlined),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15)),
                    ),
                  ),
                  const SizedBox(height: 30),
                  NiceButton(
                    text: 'Đăng ký tài khoản',
                    onTap: () {
                      signUpFormBloc.submit();
                    },
                  )
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
