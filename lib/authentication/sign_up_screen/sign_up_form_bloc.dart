import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:diabetichero_app/presentation/widgets/vietnamese/vietnamese_field_bloc_validators.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_form_bloc/flutter_form_bloc.dart';

class SignUpFormBloc extends FormBloc<String, String> {
  final fullName = TextFieldBloc(
    validators: [VietnameseFieldBlocValidators.required],
  );
  final email = TextFieldBloc(
    validators: [
      VietnameseFieldBlocValidators.required,
      VietnameseFieldBlocValidators.email,
    ],
    asyncValidatorDebounceTime: const Duration(milliseconds: 300),
    asyncValidators: [VietnameseFieldBlocValidators.isRegisteredEmail],
  );
  final password = TextFieldBloc(
    validators: [
      VietnameseFieldBlocValidators.required,
      VietnameseFieldBlocValidators.checkLength6,
    ],
  );
  final confirmPassword = TextFieldBloc(
    validators: [VietnameseFieldBlocValidators.required],
  );

  Validator<String> _confirmPassword(TextFieldBloc passwordTextFieldBloc) {
    return (String? confirmPassword) {
      if (confirmPassword == passwordTextFieldBloc.value) {
        return null;
      }
      return 'Mật khẩu không khớp';
    };
  }

  SignUpFormBloc() {
    addFieldBlocs(fieldBlocs: [fullName, email, password, confirmPassword]);

    confirmPassword
      ..addValidators([_confirmPassword(password)])
      ..subscribeToFieldBlocs([password]);
  }

  @override
  FutureOr<void> onSubmitting() async {
    try {
      // 1. Tạo tài khoản trên Firebase Auth (Firebase tự bảo mật mật khẩu)
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email.value,
        password: password.value,
      );

      // 2. Chỉ lưu thông tin công khai vào Firestore (ĐÃ XÓA PASSWORD)
      await FirebaseFirestore.instance
          .collection('doctors')
          .doc(email.value)
          .set({
        'fullName': fullName.value,
        'email': email.value,
      });
      emitSuccess();
    } catch (e) {
      emitFailure(
          failureResponse: 'Đăng ký thất bại. Email có thể đã tồn tại.');
    }
  }
}
