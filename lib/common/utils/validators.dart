// Checks that a string looks like a dialable USSD code
class UssdValidator {
  static final RegExp _pattern = RegExp(r'^[*#][0-9*#]*#$');

  static bool isValid(String code) => _pattern.hasMatch(code);
}
