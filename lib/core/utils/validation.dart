class Validation {
  static isAbove18Years(DateTime date) {
    final currentDate = DateTime.now();
    final age = currentDate.year - date.year;
    if (age < 18 ||
        (age == 18 && currentDate.month < date.month) ||
        (age == 18 &&
            currentDate.month == date.month &&
            currentDate.day < date.day)) {
      return false;
    }
    return true;
  }

  // validate email
  static bool isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  /// Function check if string contains a number
  static bool containsNumber(String input) {
    final numberRegex = RegExp(r'[0-9]');
    return numberRegex.hasMatch(input);
  }

  /// Function check if string contains an alphabet
  static bool containsAlphabet(String input) {
    final alphabetRegex = RegExp(r'[A-Za-z]');
    return alphabetRegex.hasMatch(input);
  }
}
