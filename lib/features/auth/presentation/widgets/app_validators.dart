class AppValidators {
  static final _emailRegExp = RegExp(
    r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?\.([a-zA-Z]{2,})$",
  );

  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) return 'Введіть email';
    if (!_emailRegExp.hasMatch(value.trim())) {
      return 'Невірний формат електронної пошти';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Введіть пароль';
    if (value.length < 6) return 'Пароль має бути не менше 6 символів';
    if (!value.contains(RegExp(r'[A-Z]'))) {
      return 'Пароль має містити хоча б одну велику літеру';
    }
    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'Пароль має містити хоча б одну цифру';
    }
    return null;
  }

  static String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) return 'Підтвердіть пароль';
    if (value != password) return 'Паролі не співпадають';
    return null;
  }
}
