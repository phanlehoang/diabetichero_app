import 'dart:async';

import 'package:diabetichero_app/presentation/widgets/nice_widgets/nice_export.dart';
import 'package:diabetichero_app/presentation/widgets/status/show_toast.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_bloc/flutter_form_bloc.dart';

import '../../presentation/widgets/vietnamese/vietnamese_field_bloc_validators.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF81D4FA), // Màu xanh nhạt y tế
              Colors.white,
            ],
          ),
        ),
        child: NiceInternetScreen(
          child: SafeArea(
            bottom: false,
            child: Stack(
              children: [
                // Nút Back
                Positioned(
                  top: 10,
                  left: 10,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new,
                        color: Colors.white),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),

                // Phần nội dung form
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    height: height * 0.85,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(50),
                        topRight: Radius.circular(50),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 10,
                          offset: Offset(0, -5),
                        ),
                      ],
                    ),
                    child: ListView(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      children: [
                        SizedBox(height: height * 0.06),
                        const Text(
                          'ĐẶT LẠI MẬT KHẨU',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF2C3E50),
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: height * 0.02),
                        Center(
                          child: Container(
                            height: 3,
                            width: width * 0.2,
                            decoration: BoxDecoration(
                              color: const Color(0xFF81D4FA),
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        SizedBox(height: height * 0.08),
                        const Text(
                          'Vui lòng nhập địa chỉ email đã đăng ký.\nChúng tôi sẽ gửi cho bạn đường dẫn để đặt lại mật khẩu.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.black54,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 30),
                        BlocProvider<ResetPasswordFormBloc>(
                          create: (context) => ResetPasswordFormBloc(),
                          child: Builder(builder: (ct) {
                            final formBloc =
                                BlocProvider.of<ResetPasswordFormBloc>(ct);
                            return FormBlocListener(
                              formBloc: formBloc,
                              onSuccess: (context, state) {
                                showToast(
                                    'Đã gửi email. Vui lòng kiểm tra hộp thư!');
                              },
                              onFailure: (context, state) {
                                showToast(state.failureResponse?.toString() ??
                                    'Không thể gửi email. Vui lòng thử lại!');
                              },
                              child: Column(
                                children: [
                                  TextFieldBlocBuilder(
                                    textFieldBloc: formBloc.email,
                                    keyboardType: TextInputType.emailAddress,
                                    decoration: InputDecoration(
                                      labelText: 'Email của bạn',
                                      prefixIcon:
                                          const Icon(Icons.email_outlined),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 30),
                                  NiceButton(
                                    text: 'Gửi yêu cầu',
                                    onTap: () {
                                      FocusScope.of(context)
                                          .unfocus(); // Ẩn bàn phím khi bấm
                                      formBloc.submit();
                                    },
                                  ),
                                ],
                              ),
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------
// PHẦN LOGIC XỬ LÝ (BLOC & FIREBASE)
// ---------------------------------------------------------

class ResetPasswordFormBloc extends FormBloc<String, String> {
  final email = TextFieldBloc(
    validators: [
      VietnameseFieldBlocValidators.required,
      VietnameseFieldBlocValidators.email
    ],
  );

  ResetPasswordFormBloc() {
    addFieldBlocs(fieldBlocs: [email]);
  }

  @override
  FutureOr<void> onSubmitting() {
    resetPassword(email: email.value).then((status) {
      if (status == null) {
        emitSuccess(canSubmitAgain: true);
      } else {
        emitFailure(failureResponse: status.toString());
      }
    });
  }
}

Future<String?> resetPassword({required String email}) async {
  dynamic _status;
  await FirebaseAuth.instance
      .sendPasswordResetEmail(email: email)
      .then((value) => _status = null)
      .catchError((e) => _status = e);
  return _status;
}
