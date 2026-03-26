class Validator {
  static String? validateDate(DateTime? date) {
    if (date == null) return "Vui long chon ngay";

    final now = DateTime.now();
    if (date.isBefore(DateTime(now.year, now.month, now.day))) {
      return "Ngay khong hop le (trong qua khu)";
    }
    return null;
  }
}