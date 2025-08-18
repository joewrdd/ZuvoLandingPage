import 'package:intl/intl.dart';

/// Professional formatter utilities for enterprise-level web applications
/// Provides comprehensive formatting solutions for dates, numbers, text, and validation
class CustomFormatter {
  CustomFormatter._(); // Private constructor to prevent instantiation

  // ========================
  // DATE & TIME FORMATTERS
  // ========================

  /// Formats date with custom pattern
  static String formatDate(DateTime? date, {String pattern = 'dd MMM yyyy'}) {
    date ??= DateTime.now();
    return DateFormat(pattern).format(date);
  }

  /// Formats date and time together
  static String formatDateTime(DateTime? date,
      {String pattern = 'dd MMM yyyy, hh:mm a'}) {
    date ??= DateTime.now();
    return DateFormat(pattern).format(date);
  }

  /// Formats date for API calls (ISO 8601)
  static String formatDateForApi(DateTime? date) {
    date ??= DateTime.now();
    return DateFormat('yyyy-MM-dd').format(date);
  }

  /// Formats datetime for API calls with timezone
  static String formatDateTimeForApi(DateTime? date) {
    date ??= DateTime.now();
    return date.toIso8601String();
  }

  /// Returns relative time (e.g., "2 hours ago", "3 days ago")
  static String formatRelativeTime(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays > 365) {
      final years = (difference.inDays / 365).floor();
      return '$years ${years == 1 ? 'year' : 'years'} ago';
    } else if (difference.inDays > 30) {
      final months = (difference.inDays / 30).floor();
      return '$months ${months == 1 ? 'month' : 'months'} ago';
    } else if (difference.inDays > 0) {
      return '${difference.inDays} ${difference.inDays == 1 ? 'day' : 'days'} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} ${difference.inHours == 1 ? 'hour' : 'hours'} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} ${difference.inMinutes == 1 ? 'minute' : 'minutes'} ago';
    } else {
      return 'Just now';
    }
  }

  /// Formats duration in human readable format
  static String formatDuration(Duration duration) {
    final days = duration.inDays;
    final hours = duration.inHours % 24;
    final minutes = duration.inMinutes % 60;
    final seconds = duration.inSeconds % 60;

    final parts = <String>[];
    if (days > 0) parts.add('${days}d');
    if (hours > 0) parts.add('${hours}h');
    if (minutes > 0) parts.add('${minutes}m');
    if (seconds > 0 && days == 0) parts.add('${seconds}s');

    return parts.isEmpty ? '0s' : parts.join(' ');
  }

  // ========================
  // NUMBER FORMATTERS
  // ========================

  /// Formats currency with locale support
  static String formatCurrency(double amount,
      {String locale = 'en_US', String symbol = '\$', int decimalDigits = 2}) {
    return NumberFormat.currency(
      locale: locale,
      symbol: symbol,
      decimalDigits: decimalDigits,
    ).format(amount);
  }

  /// Formats large numbers with K, M, B suffixes
  static String formatCompactNumber(num number) {
    return NumberFormat.compact().format(number);
  }

  /// Formats percentage
  static String formatPercentage(double value, {int decimalPlaces = 1}) {
    return NumberFormat.percentPattern().format(value / 100);
  }

  /// Formats file size in bytes to human readable format
  static String formatFileSize(int bytes) {
    if (bytes <= 0) return '0 B';

    const suffixes = ['B', 'KB', 'MB', 'GB', 'TB'];
    final i = (bytes.bitLength - 1) ~/ 10;
    final size = bytes / (1024 << (10 * (i - 1)));

    return '${size.toStringAsFixed(i == 0 ? 0 : 1)} ${suffixes[i]}';
  }

  /// Formats number with thousand separators
  static String formatNumber(num number, {int decimalPlaces = 0}) {
    return NumberFormat('#,##0.${'0' * decimalPlaces}').format(number);
  }

  /// Formats decimal number with specified precision
  static String formatDecimal(double number, {int decimalPlaces = 2}) {
    return number.toStringAsFixed(decimalPlaces);
  }

  // ========================
  // TEXT FORMATTERS
  // ========================

  /// Capitalizes first letter of each word
  static String toTitleCase(String text) {
    if (text.isEmpty) return text;
    return text.split(' ').map((word) {
      if (word.isEmpty) return word;
      return '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}';
    }).join(' ');
  }

  /// Capitalizes first letter of sentence
  static String toSentenceCase(String text) {
    if (text.isEmpty) return text;
    return '${text[0].toUpperCase()}${text.substring(1).toLowerCase()}';
  }

  /// Formats name (proper case with special handling)
  static String formatName(String name) {
    if (name.isEmpty) return name;

    // Handle special cases like "McDonald", "O'Connor", etc.
    final words = name.toLowerCase().split(' ');
    final formatted = words.map((word) {
      if (word.isEmpty) return word;

      // Handle hyphenated names
      if (word.contains('-')) {
        return word.split('-').map((part) => toTitleCase(part)).join('-');
      }

      // Handle apostrophes (O'Connor, D'Angelo)
      if (word.contains("'")) {
        final parts = word.split("'");
        return "${toTitleCase(parts[0])}'${toTitleCase(parts[1])}";
      }

      return toTitleCase(word);
    }).join(' ');

    return formatted;
  }

  /// Truncates text with ellipsis
  static String truncateText(String text, int maxLength,
      {String suffix = '...'}) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength - suffix.length)}$suffix';
  }

  /// Removes extra whitespaces and normalizes text
  static String normalizeText(String text) {
    return text.trim().replaceAll(RegExp(r'\s+'), ' ');
  }

  /// Formats address in a standardized way
  static String formatAddress({
    required String street,
    required String city,
    required String state,
    required String zipCode,
    String? country,
  }) {
    final addressParts = [
      normalizeText(street),
      normalizeText(city),
      normalizeText(state),
      normalizeText(zipCode),
    ];

    if (country != null && country.isNotEmpty) {
      addressParts.add(normalizeText(country));
    }

    return addressParts.where((part) => part.isNotEmpty).join(', ');
  }

  // ========================
  // PHONE NUMBER FORMATTERS
  // ========================

  /// Formats US phone number: (123) 456-7890
  static String formatPhoneNumber(String phoneNumber) {
    final digitsOnly = phoneNumber.replaceAll(RegExp(r'\D'), '');

    if (digitsOnly.length == 10) {
      return '(${digitsOnly.substring(0, 3)}) ${digitsOnly.substring(3, 6)}-${digitsOnly.substring(6)}';
    } else if (digitsOnly.length == 11 && digitsOnly.startsWith('1')) {
      return '+1 (${digitsOnly.substring(1, 4)}) ${digitsOnly.substring(4, 7)}-${digitsOnly.substring(7)}';
    }

    return phoneNumber; // Return original if format not recognized
  }

  /// Formats international phone number with country code
  static String formatInternationalPhoneNumber(String phoneNumber) {
    final digitsOnly = phoneNumber.replaceAll(RegExp(r'\D'), '');

    if (digitsOnly.length < 7) return phoneNumber;

    // Add + if not present and starts with country code
    if (!phoneNumber.startsWith('+') && digitsOnly.length > 10) {
      return '+$digitsOnly';
    }

    return phoneNumber;
  }

  // ========================
  // VALIDATION & SANITIZATION
  // ========================

  /// Sanitizes HTML input by removing dangerous tags
  static String sanitizeHtml(String input) {
    return input
        .replaceAll(
            RegExp(r'<script[^>]*>.*?</script>', caseSensitive: false), '')
        .replaceAll(RegExp(r'<[^>]*>'), '')
        .replaceAll(RegExp(r'&[a-zA-Z]+;'), '');
  }

  /// Formats email to lowercase and trims whitespace
  static String formatEmail(String email) {
    return email.trim().toLowerCase();
  }

  /// Formats URL to ensure it has protocol
  static String formatUrl(String url) {
    if (url.isEmpty) return url;

    final trimmed = url.trim();
    if (!trimmed.startsWith('http://') && !trimmed.startsWith('https://')) {
      return 'https://$trimmed';
    }

    return trimmed;
  }

  /// Formats credit card number with spaces: 1234 5678 9012 3456
  static String formatCreditCard(String cardNumber) {
    final digitsOnly = cardNumber.replaceAll(RegExp(r'\D'), '');
    final formatted = StringBuffer();

    for (int i = 0; i < digitsOnly.length; i++) {
      if (i > 0 && i % 4 == 0) {
        formatted.write(' ');
      }
      formatted.write(digitsOnly[i]);
    }

    return formatted.toString();
  }

  /// Masks sensitive data (e.g., credit card: **** **** **** 1234)
  static String maskSensitiveData(String data,
      {int visibleChars = 4, String maskChar = '*'}) {
    if (data.length <= visibleChars) return data;

    final visiblePart = data.substring(data.length - visibleChars);
    final maskedPart = maskChar * (data.length - visibleChars);

    return maskedPart + visiblePart;
  }

  // ========================
  // LEGACY METHODS (for backward compatibility)
  // ========================

  /// Legacy method - use formatDateTime instead
  @Deprecated('Use formatDateTime instead')
  static String formatDateLegacy(DateTime? date) {
    date ??= DateTime.now();
    final onlyDate = DateFormat('dd/MM/yyyy').format(date);
    final onlyTime = DateFormat('hh:mm').format(date);
    return '$onlyDate at $onlyTime';
  }

  /// Legacy method - kept for backward compatibility
  static String internationalFormatPhoneNumber(String phoneNumber) {
    return formatInternationalPhoneNumber(phoneNumber);
  }
}
