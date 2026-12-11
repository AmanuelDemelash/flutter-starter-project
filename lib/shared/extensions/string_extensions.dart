/// String Extensions
///
/// Useful extensions on String for common operations.
///
/// ## Usage:
/// ```dart
/// // Validation
/// 'test@email.com'.isValidEmail; // true
/// 'abc'.isValidEmail; // false
/// '1234567890'.isValidPhone; // true
///
/// // Formatting
/// 'hello world'.capitalize; // 'Hello world'
/// 'hello world'.titleCase; // 'Hello World'
///
/// // Nullability
/// ''.orNull; // null
/// 'text'.orNull; // 'text'
/// ```
library;

/// Extensions on String
extension StringExtensions on String {
  // ─────────────────────────────────────────────────────────────────────────
  // Validation
  // ─────────────────────────────────────────────────────────────────────────

  /// Check if string is a valid email
  bool get isValidEmail {
    if (isEmpty) return false;
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(this);
  }

  /// Check if string is a valid phone number
  bool get isValidPhone {
    if (isEmpty) return false;
    final phoneRegex = RegExp(r'^\+?[\d\s-]{10,}$');
    return phoneRegex.hasMatch(replaceAll(' ', ''));
  }

  /// Check if string is a valid URL
  bool get isValidUrl {
    if (isEmpty) return false;
    final urlRegex = RegExp(
      r'^https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*)$',
    );
    return urlRegex.hasMatch(this);
  }

  /// Check if string contains only digits
  bool get isNumeric {
    if (isEmpty) return false;
    return RegExp(r'^[0-9]+$').hasMatch(this);
  }

  /// Check if string contains only letters
  bool get isAlpha {
    if (isEmpty) return false;
    return RegExp(r'^[a-zA-Z]+$').hasMatch(this);
  }

  /// Check if string contains only alphanumeric characters
  bool get isAlphanumeric {
    if (isEmpty) return false;
    return RegExp(r'^[a-zA-Z0-9]+$').hasMatch(this);
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Formatting
  // ─────────────────────────────────────────────────────────────────────────

  /// Capitalize first letter
  String get capitalize {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  /// Convert to title case
  String get titleCase {
    if (isEmpty) return this;
    return split(' ').map((word) => word.capitalize).join(' ');
  }

  /// Remove all whitespace
  String get removeWhitespace => replaceAll(RegExp(r'\s+'), '');

  /// Truncate with ellipsis
  String truncate(int maxLength, {String ellipsis = '...'}) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength - ellipsis.length)}$ellipsis';
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Nullability
  // ─────────────────────────────────────────────────────────────────────────

  /// Return null if empty, otherwise return string
  String? get orNull => isEmpty ? null : this;

  /// Return default value if empty
  String ifEmpty(String defaultValue) => isEmpty ? defaultValue : this;
}

/// Extensions on nullable String
extension NullableStringExtensions on String? {
  /// Check if null or empty
  bool get isNullOrEmpty => this == null || this!.isEmpty;

  /// Check if not null and not empty
  bool get isNotNullOrEmpty => !isNullOrEmpty;

  /// Return empty string if null
  String get orEmpty => this ?? '';
}
