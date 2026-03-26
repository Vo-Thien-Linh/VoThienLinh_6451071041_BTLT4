class Validator {
  static String? validateAge(String? value) {
    if (value == null || value.isEmpty) {
      return "Khong duoc de trong";
    }

    final age = int.tryParse(value);
    if (age == null || age <= 0) {
      return "Tuoi phai > 0";
    }

    return null;
  }
}