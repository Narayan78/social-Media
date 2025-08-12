class Validator {
  static String? validateRequiredField(String? text) {
    if (text == null || text == "") {
      return '* Required';
    }
    return null;
  }
}
