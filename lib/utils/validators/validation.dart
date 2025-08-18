/// Professional validation utilities for enterprise-level web applications
/// Provides comprehensive validation solutions for forms, user input, and data integrity
class CustomValidator {
  CustomValidator._(); // Private constructor to prevent instantiation

  // ========================
  // BASIC FIELD VALIDATORS
  // ========================

  /// Validates if a field is not empty
  static String? validateEmptyText(String? fieldName, String? value) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required.';
    }
    return null;
  }

  /// Validates required field with custom message
  static String? validateRequired(String? value, {String? fieldName}) {
    if (value == null || value.trim().isEmpty) {
      return '${fieldName ?? 'This field'} is required.';
    }
    return null;
  }

  /// Validates minimum length
  static String? validateMinLength(String? value, int minLength,
      {String? fieldName}) {
    if (value == null || value.length < minLength) {
      return '${fieldName ?? 'Field'} must be at least $minLength characters long.';
    }
    return null;
  }

  /// Validates maximum length
  static String? validateMaxLength(String? value, int maxLength,
      {String? fieldName}) {
    if (value != null && value.length > maxLength) {
      return '${fieldName ?? 'Field'} must not exceed $maxLength characters.';
    }
    return null;
  }

  /// Validates length range
  static String? validateLength(String? value, int minLength, int maxLength,
      {String? fieldName}) {
    if (value == null) return '${fieldName ?? 'Field'} is required.';

    if (value.length < minLength) {
      return '${fieldName ?? 'Field'} must be at least $minLength characters long.';
    }

    if (value.length > maxLength) {
      return '${fieldName ?? 'Field'} must not exceed $maxLength characters.';
    }

    return null;
  }

  // ========================
  // EMAIL & USERNAME VALIDATORS
  // ========================

  /// Enhanced email validation with multiple checks
  static String? validateEmail(String? value, {bool isRequired = true}) {
    if (value == null || value.trim().isEmpty) {
      return isRequired ? 'Email is required.' : null;
    }

    final email = value.trim().toLowerCase();

    // Basic format check
    final emailRegExp =
        RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    if (!emailRegExp.hasMatch(email)) {
      return 'Please enter a valid email address.';
    }

    // Check for consecutive dots
    if (email.contains('..')) {
      return 'Email cannot contain consecutive dots.';
    }

    // Check for valid TLD length
    final parts = email.split('@');
    if (parts.length != 2) return 'Invalid email format.';

    final domain = parts[1];
    final tld = domain.split('.').last;
    if (tld.length < 2) {
      return 'Invalid domain extension.';
    }

    return null;
  }

  /// Professional username validation
  static String? validateUsername(String? username,
      {int minLength = 3, int maxLength = 20}) {
    if (username == null || username.isEmpty) {
      return 'Username is required.';
    }

    // Length validation
    if (username.length < minLength || username.length > maxLength) {
      return 'Username must be between $minLength and $maxLength characters.';
    }

    // Pattern validation: letters, numbers, underscore, hyphen
    const pattern = r"^[a-zA-Z0-9_-]+$";
    final regex = RegExp(pattern);
    if (!regex.hasMatch(username)) {
      return 'Username can only contain letters, numbers, underscores, and hyphens.';
    }

    // Cannot start or end with special characters
    if (username.startsWith('_') ||
        username.startsWith('-') ||
        username.endsWith('_') ||
        username.endsWith('-')) {
      return 'Username cannot start or end with underscore or hyphen.';
    }

    // Cannot contain consecutive special characters
    if (username.contains('__') ||
        username.contains('--') ||
        username.contains('_-') ||
        username.contains('-_')) {
      return 'Username cannot contain consecutive special characters.';
    }

    return null;
  }

  // ========================
  // PASSWORD VALIDATORS
  // ========================

  /// Comprehensive password validation
  static String? validatePassword(
    String? value, {
    int minLength = 8,
    bool requireUppercase = true,
    bool requireLowercase = true,
    bool requireNumbers = true,
    bool requireSpecialChars = true,
  }) {
    if (value == null || value.isEmpty) {
      return 'Password is required.';
    }

    if (value.length < minLength) {
      return 'Password must be at least $minLength characters long.';
    }

    if (requireUppercase && !value.contains(RegExp(r'[A-Z]'))) {
      return 'Password must contain at least one uppercase letter.';
    }

    if (requireLowercase && !value.contains(RegExp(r'[a-z]'))) {
      return 'Password must contain at least one lowercase letter.';
    }

    if (requireNumbers && !value.contains(RegExp(r'[0-9]'))) {
      return 'Password must contain at least one number.';
    }

    if (requireSpecialChars &&
        !value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return 'Password must contain at least one special character.';
    }

    // Check for common weak patterns
    if (value.toLowerCase().contains('password') ||
        value.toLowerCase().contains('123456') ||
        value.toLowerCase().contains('qwerty')) {
      return 'Password contains common patterns and is not secure.';
    }

    return null;
  }

  /// Validates password confirmation
  static String? validatePasswordConfirmation(
      String? password, String? confirmPassword) {
    if (confirmPassword == null || confirmPassword.isEmpty) {
      return 'Please confirm your password.';
    }

    if (password != confirmPassword) {
      return 'Passwords do not match.';
    }

    return null;
  }

  // ========================
  // PHONE NUMBER VALIDATORS
  // ========================

  /// US phone number validation
  static String? validatePhoneNumber(String? value, {bool isRequired = true}) {
    if (value == null || value.trim().isEmpty) {
      return isRequired ? 'Phone number is required.' : null;
    }

    // Remove all non-digit characters
    final digitsOnly = value.replaceAll(RegExp(r'\D'), '');

    // US phone number: 10 digits or 11 digits (with country code 1)
    if (digitsOnly.length == 10) {
      return null; // Valid 10-digit US number
    } else if (digitsOnly.length == 11 && digitsOnly.startsWith('1')) {
      return null; // Valid 11-digit US number with country code
    } else {
      return 'Please enter a valid phone number.';
    }
  }

  /// International phone number validation
  static String? validateInternationalPhoneNumber(String? value,
      {bool isRequired = true}) {
    if (value == null || value.trim().isEmpty) {
      return isRequired ? 'Phone number is required.' : null;
    }

    // Remove all non-digit characters except +
    final cleanedValue = value.replaceAll(RegExp(r'[^\d+]'), '');

    // Must start with + and have at least 8 digits total
    if (!cleanedValue.startsWith('+')) {
      return 'International phone number must start with country code (+).';
    }

    final digitsOnly = cleanedValue.substring(1); // Remove +
    if (digitsOnly.length < 7 || digitsOnly.length > 15) {
      return 'Phone number must be between 7 and 15 digits.';
    }

    return null;
  }

  // ========================
  // FINANCIAL VALIDATORS
  // ========================

  /// Credit card number validation using Luhn algorithm
  static String? validateCreditCard(String? value, {bool isRequired = true}) {
    if (value == null || value.trim().isEmpty) {
      return isRequired ? 'Credit card number is required.' : null;
    }

    final digitsOnly = value.replaceAll(RegExp(r'\D'), '');

    // Check length (13-19 digits for most cards)
    if (digitsOnly.length < 13 || digitsOnly.length > 19) {
      return 'Invalid credit card number length.';
    }

    // Luhn algorithm check
    if (!_luhnCheck(digitsOnly)) {
      return 'Invalid credit card number.';
    }

    return null;
  }

  /// CVV validation
  static String? validateCVV(String? value, {bool isRequired = true}) {
    if (value == null || value.trim().isEmpty) {
      return isRequired ? 'CVV is required.' : null;
    }

    final digitsOnly = value.replaceAll(RegExp(r'\D'), '');

    if (digitsOnly.length < 3 || digitsOnly.length > 4) {
      return 'CVV must be 3 or 4 digits.';
    }

    return null;
  }

  /// Bank account number validation
  static String? validateBankAccount(String? value, {bool isRequired = true}) {
    if (value == null || value.trim().isEmpty) {
      return isRequired ? 'Account number is required.' : null;
    }

    final digitsOnly = value.replaceAll(RegExp(r'\D'), '');

    if (digitsOnly.length < 8 || digitsOnly.length > 17) {
      return 'Account number must be between 8 and 17 digits.';
    }

    return null;
  }

  /// Routing number validation (US)
  static String? validateRoutingNumber(String? value,
      {bool isRequired = true}) {
    if (value == null || value.trim().isEmpty) {
      return isRequired ? 'Routing number is required.' : null;
    }

    final digitsOnly = value.replaceAll(RegExp(r'\D'), '');

    if (digitsOnly.length != 9) {
      return 'Routing number must be exactly 9 digits.';
    }

    // ABA routing number checksum validation
    if (!_validateRoutingChecksum(digitsOnly)) {
      return 'Invalid routing number.';
    }

    return null;
  }

  // ========================
  // DATE & TIME VALIDATORS
  // ========================

  /// Date validation
  static String? validateDate(String? value, {bool isRequired = true}) {
    if (value == null || value.trim().isEmpty) {
      return isRequired ? 'Date is required.' : null;
    }

    try {
      DateTime.parse(value);
      return null;
    } catch (e) {
      return 'Please enter a valid date.';
    }
  }

  /// Age validation
  static String? validateAge(String? value,
      {int minAge = 0, int maxAge = 150}) {
    if (value == null || value.trim().isEmpty) {
      return 'Age is required.';
    }

    final age = int.tryParse(value);
    if (age == null) {
      return 'Please enter a valid age.';
    }

    if (age < minAge || age > maxAge) {
      return 'Age must be between $minAge and $maxAge.';
    }

    return null;
  }

  /// Birth date validation
  static String? validateBirthDate(DateTime? birthDate,
      {int minAge = 0, int maxAge = 150}) {
    if (birthDate == null) {
      return 'Birth date is required.';
    }

    final now = DateTime.now();
    final age = now.year - birthDate.year;

    if (birthDate.isAfter(now)) {
      return 'Birth date cannot be in the future.';
    }

    if (age < minAge) {
      return 'Must be at least $minAge years old.';
    }

    if (age > maxAge) {
      return 'Invalid birth date.';
    }

    return null;
  }

  // ========================
  // URL & WEBSITE VALIDATORS
  // ========================

  /// URL validation
  static String? validateUrl(String? value, {bool isRequired = true}) {
    if (value == null || value.trim().isEmpty) {
      return isRequired ? 'URL is required.' : null;
    }

    final urlPattern = RegExp(
        r'^https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*)$');

    if (!urlPattern.hasMatch(value)) {
      return 'Please enter a valid URL.';
    }

    return null;
  }

  /// Domain validation
  static String? validateDomain(String? value, {bool isRequired = true}) {
    if (value == null || value.trim().isEmpty) {
      return isRequired ? 'Domain is required.' : null;
    }

    final domainPattern =
        RegExp(r'^[a-zA-Z0-9][a-zA-Z0-9-]{1,61}[a-zA-Z0-9]\.[a-zA-Z]{2,}$');

    if (!domainPattern.hasMatch(value)) {
      return 'Please enter a valid domain.';
    }

    return null;
  }

  // ========================
  // LOCATION VALIDATORS
  // ========================

  /// US ZIP code validation
  static String? validateZipCode(String? value, {bool isRequired = true}) {
    if (value == null || value.trim().isEmpty) {
      return isRequired ? 'ZIP code is required.' : null;
    }

    // US ZIP code: 5 digits or 5+4 format
    final zipPattern = RegExp(r'^\d{5}(-\d{4})?$');

    if (!zipPattern.hasMatch(value)) {
      return 'Please enter a valid ZIP code.';
    }

    return null;
  }

  /// Postal code validation (international)
  static String? validatePostalCode(String? value, String countryCode,
      {bool isRequired = true}) {
    if (value == null || value.trim().isEmpty) {
      return isRequired ? 'Postal code is required.' : null;
    }

    final patterns = {
      'US': r'^\d{5}(-\d{4})?$',
      'CA': r'^[A-Za-z]\d[A-Za-z] \d[A-Za-z]\d$',
      'UK': r'^[A-Za-z]{1,2}\d[A-Za-z\d]? \d[A-Za-z]{2}$',
      'AU': r'^\d{4}$',
      'DE': r'^\d{5}$',
      'FR': r'^\d{5}$',
    };

    final pattern = patterns[countryCode.toUpperCase()];
    if (pattern == null) {
      return null; // No validation for unknown country codes
    }

    if (!RegExp(pattern).hasMatch(value)) {
      return 'Please enter a valid postal code.';
    }

    return null;
  }

  // ========================
  // BUSINESS VALIDATORS
  // ========================

  /// Social Security Number validation (US)
  static String? validateSSN(String? value, {bool isRequired = true}) {
    if (value == null || value.trim().isEmpty) {
      return isRequired ? 'SSN is required.' : null;
    }

    final digitsOnly = value.replaceAll(RegExp(r'\D'), '');

    if (digitsOnly.length != 9) {
      return 'SSN must be exactly 9 digits.';
    }

    // Check for invalid SSN patterns
    if (digitsOnly == '000000000' ||
        digitsOnly == '123456789' ||
        digitsOnly.startsWith('000') ||
        digitsOnly.startsWith('666') ||
        digitsOnly.startsWith('9')) {
      return 'Invalid SSN format.';
    }

    return null;
  }

  /// Tax ID validation (EIN - US)
  static String? validateEIN(String? value, {bool isRequired = true}) {
    if (value == null || value.trim().isEmpty) {
      return isRequired ? 'EIN is required.' : null;
    }

    final digitsOnly = value.replaceAll(RegExp(r'\D'), '');

    if (digitsOnly.length != 9) {
      return 'EIN must be exactly 9 digits.';
    }

    // Basic EIN format validation
    final einPattern = RegExp(r'^\d{2}-\d{7}$');
    final formattedEIN =
        '${digitsOnly.substring(0, 2)}-${digitsOnly.substring(2)}';

    if (!einPattern.hasMatch(formattedEIN)) {
      return 'Invalid EIN format.';
    }

    return null;
  }

  // ========================
  // NUMERIC VALIDATORS
  // ========================

  /// Integer validation
  static String? validateInteger(String? value,
      {bool isRequired = true, int? min, int? max}) {
    if (value == null || value.trim().isEmpty) {
      return isRequired ? 'This field is required.' : null;
    }

    final intValue = int.tryParse(value);
    if (intValue == null) {
      return 'Please enter a valid number.';
    }

    if (min != null && intValue < min) {
      return 'Value must be at least $min.';
    }

    if (max != null && intValue > max) {
      return 'Value must not exceed $max.';
    }

    return null;
  }

  /// Decimal validation
  static String? validateDecimal(String? value,
      {bool isRequired = true, double? min, double? max, int? decimalPlaces}) {
    if (value == null || value.trim().isEmpty) {
      return isRequired ? 'This field is required.' : null;
    }

    final doubleValue = double.tryParse(value);
    if (doubleValue == null) {
      return 'Please enter a valid decimal number.';
    }

    if (min != null && doubleValue < min) {
      return 'Value must be at least $min.';
    }

    if (max != null && doubleValue > max) {
      return 'Value must not exceed $max.';
    }

    if (decimalPlaces != null) {
      final parts = value.split('.');
      if (parts.length > 1 && parts[1].length > decimalPlaces) {
        return 'Maximum $decimalPlaces decimal places allowed.';
      }
    }

    return null;
  }

  // ========================
  // HELPER METHODS
  // ========================

  /// Luhn algorithm for credit card validation
  static bool _luhnCheck(String cardNumber) {
    int sum = 0;
    bool alternate = false;

    for (int i = cardNumber.length - 1; i >= 0; i--) {
      int digit = int.parse(cardNumber[i]);

      if (alternate) {
        digit *= 2;
        if (digit > 9) {
          digit = (digit % 10) + 1;
        }
      }

      sum += digit;
      alternate = !alternate;
    }

    return (sum % 10) == 0;
  }

  /// Routing number checksum validation
  static bool _validateRoutingChecksum(String routing) {
    if (routing.length != 9) return false;

    final digits = routing.split('').map(int.parse).toList();
    final checksum = (3 * (digits[0] + digits[3] + digits[6]) +
            7 * (digits[1] + digits[4] + digits[7]) +
            (digits[2] + digits[5] + digits[8])) %
        10;

    return checksum == 0;
  }

  // ========================
  // LEGACY METHODS (for backward compatibility)
  // ========================

  /// Legacy password method - use validatePassword instead
  @Deprecated('Use validatePassword with custom parameters instead')
  static String? validatePasswordLegacy(String? value) {
    return validatePassword(value, minLength: 6, requireSpecialChars: true);
  }

  /// Legacy phone method - use validatePhoneNumber instead
  @Deprecated('Use validatePhoneNumber instead')
  static String? validatePhoneNumberLegacy(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required.';
    }

    final phoneRegExp = RegExp(r'^\d{12}$');
    if (!phoneRegExp.hasMatch(value)) {
      return 'Invalid phone number format (12 digits required).';
    }

    return null;
  }
}
