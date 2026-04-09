class AppValidators {
  static String? validateUsername(String? value, String emptyError) {
    if (value == null || value.trim().isEmpty) return emptyError;
    
    final regex = RegExp(r'^[a-zA-Z0-9]{3,20}$');
    if (!regex.hasMatch(value)) {
      return 'Username must be 3-20 alphanumeric characters';
    }
    return null;
  }

  static String? validatePassword(String? value, String emptyError) {
    if (value == null || value.trim().isEmpty) return emptyError;

    if (value.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  static String? validateEmail(String? value, String emptyError) {
    if (value == null || value.trim().isEmpty) return emptyError;
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!regex.hasMatch(value.trim())) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  static String? validateName(String? value, String emptyError) {
    if (value == null || value.trim().isEmpty) return emptyError;

    final regex = RegExp(r'^[a-zA-Z\s]{2,}$');
    if (!regex.hasMatch(value.trim())) {
      return 'Please enter a valid name (letters only, min 2 chars)';
    }
    return null;
  }
}