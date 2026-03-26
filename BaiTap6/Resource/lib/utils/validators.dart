class Validators {
  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Nhập email';
    }

    final emailRegExp = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!emailRegExp.hasMatch(value.trim())) {
      return 'Email không hợp lệ';
    }

    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Nhập mật khẩu';
    }

    if (value.length < 6) {
      return 'Mật khẩu phải có ít nhất 6 ký tự';
    }

    return null;
  }

  static String? confirmPassword(String password, String? confirm) {
    if (confirm == null || confirm.isEmpty) {
      return 'Nhập lại mật khẩu';
    }

    if (password != confirm) {
      return 'Mật khẩu xác nhận không khớp';
    }

    return null;
  }
}
