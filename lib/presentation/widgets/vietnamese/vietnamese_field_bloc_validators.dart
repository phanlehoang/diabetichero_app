import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_form_bloc/flutter_form_bloc.dart';

class VietnameseFieldBlocValidators {
  static String? required(dynamic value) {
    if (value == null) return 'Ô này cần điền';
    if (value == '') {
      return 'Ô này cần điền';
    }
    return null;
  }

  static String? lightRequired(dynamic value) {
    if (value == null) return 'Bạn chưa điền';
    if (value == '') {
      return 'Bạn chưa điền';
    }
    return null;
  }

  static String? email(String value) {
    if (FieldBlocValidators.email(value) != null) {
      return 'Email này định dạng chưa chuẩn';
    }
    return null;
  }

  static Future<String?> isRegisteredEmail(String email) async {
    try {
      // fetchSignInMethodsForEmail bị xóa trong firebase_auth 6.x vì lý do bảo mật.
      // Thay thế: thử sign-in với password sai để kiểm tra email có tồn tại không.
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: '\$_dummy_check_\$',
      );
      return 'Email này đã được đăng ký';
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'user-not-found':
          return null; // Email chưa được đăng ký
        case 'wrong-password':
        case 'invalid-credential':
          return 'Email này đã được đăng ký'; // Email tồn tại
        default:
          return null;
      }
    } catch (_) {
      return 'Lỗi';
    }
  }

  //6 chữ
  static String? checkLength6(String value) {
    if (value.length < 6) {
      return 'Mật khẩu phải có ít nhất 6 kí tự';
    }
    return null;
  }
}

class Hospital {
  static String? checkLength10(String value) {
    if (value.length != 10) {
      return 'Mã bệnh nhân phải có 10 kí tự';
    }
    return null;
  }
}
