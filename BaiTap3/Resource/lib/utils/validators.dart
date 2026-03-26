class Validator {
  static String? validateCheckbox(List<String> list) {
    if (list.isEmpty) {
      return "Ban phai chon it nhat 1 so thich";
    }
    return null;
  }
}