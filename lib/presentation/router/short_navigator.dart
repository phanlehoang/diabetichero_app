import 'package:flutter/material.dart';

// Đổi tên class thành extension trên BuildContext
extension ContextNavigation on BuildContext {
  // Chuyển trang và XÓA trang hiện tại khỏi 스택 (stack) - Dùng cho Login -> Home
  void pushReplacementName(String routeName) {
    Navigator.of(this, rootNavigator: true).pushReplacementNamed(routeName);
  }

  // Chuyển trang bình thường (Có thể back lại)
  void pushName(String routeName) {
    Navigator.of(this, rootNavigator: true).pushNamed(routeName);
  }

  // Tiện tay viết thêm hàm pop (Quay lại) cho đủ bộ nhé
  void pop() {
    Navigator.of(this, rootNavigator: true).pop();
  }
}
