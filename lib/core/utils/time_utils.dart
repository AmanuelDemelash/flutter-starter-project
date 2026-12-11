/// Time Utilities
///
/// Utility functions for date/time formatting and parsing.
///
/// ## Usage:
/// ```dart
/// // Format dates
/// final formatted = TimeUtils.formatDate(DateTime.now());
/// // Output: "Feb 5, 2026"
///
/// final timeStr = TimeUtils.formatTime(DateTime.now());
/// // Output: "2:30 PM"
///
/// final dateTimeStr = TimeUtils.formatDateTime(DateTime.now());
/// // Output: "Feb 5, 2026 2:30 PM"
///
/// // Relative time
/// final relative = TimeUtils.timeAgo(DateTime.now().subtract(Duration(hours: 2)));
/// // Output: "2 hours ago"
///
/// // Parse ISO 8601 string
/// final date = TimeUtils.parseIso8601('2026-02-05T14:30:00Z');
///
/// // Check date conditions
/// final isToday = TimeUtils.isToday(someDate);
/// final isYesterday = TimeUtils.isYesterday(someDate);
/// ```
library;

import 'package:intl/intl.dart';

/// Utility class for date/time operations.
class TimeUtils {
  TimeUtils._();

  // ─────────────────────────────────────────────────────────────────────────
  // Formatters
  // ─────────────────────────────────────────────────────────────────────────

  static final DateFormat _dateFormat = DateFormat('MMM d, y');
  static final DateFormat _timeFormat = DateFormat('h:mm a');
  static final DateFormat _dateTimeFormat = DateFormat('MMM d, y h:mm a');
  static final DateFormat _shortDateFormat = DateFormat('MM/dd/yy');
  static final DateFormat _isoFormat = DateFormat("yyyy-MM-dd'T'HH:mm:ss'Z'");

  // ─────────────────────────────────────────────────────────────────────────
  // Format Methods
  // ─────────────────────────────────────────────────────────────────────────

  /// Format date as "Feb 5, 2026"
  static String formatDate(DateTime date) => _dateFormat.format(date);

  /// Format time as "2:30 PM"
  static String formatTime(DateTime date) => _timeFormat.format(date);

  /// Format date and time as "Feb 5, 2026 2:30 PM"
  static String formatDateTime(DateTime date) => _dateTimeFormat.format(date);

  /// Format date as "02/05/26"
  static String formatShortDate(DateTime date) => _shortDateFormat.format(date);

  /// Format date as ISO 8601 string
  static String formatIso8601(DateTime date) => _isoFormat.format(date.toUtc());

  /// Format with custom pattern
  static String format(DateTime date, String pattern) =>
      DateFormat(pattern).format(date);

  // ─────────────────────────────────────────────────────────────────────────
  // Parse Methods
  // ─────────────────────────────────────────────────────────────────────────

  /// Parse ISO 8601 string to DateTime
  static DateTime? parseIso8601(String? dateString) {
    if (dateString == null || dateString.isEmpty) return null;
    try {
      return DateTime.parse(dateString);
    } catch (_) {
      return null;
    }
  }

  /// Parse with custom pattern
  static DateTime? parse(String dateString, String pattern) {
    try {
      return DateFormat(pattern).parse(dateString);
    } catch (_) {
      return null;
    }
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Relative Time
  // ─────────────────────────────────────────────────────────────────────────

  /// Get relative time string (e.g., "2 hours ago", "yesterday")
  static String timeAgo(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays > 365) {
      final years = (difference.inDays / 365).floor();
      return '$years ${years == 1 ? 'year' : 'years'} ago';
    } else if (difference.inDays > 30) {
      final months = (difference.inDays / 30).floor();
      return '$months ${months == 1 ? 'month' : 'months'} ago';
    } else if (difference.inDays > 0) {
      if (difference.inDays == 1) return 'yesterday';
      return '${difference.inDays} days ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} ${difference.inHours == 1 ? 'hour' : 'hours'} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} ${difference.inMinutes == 1 ? 'minute' : 'minutes'} ago';
    } else {
      return 'just now';
    }
  }

  /// Get relative time for future dates
  static String timeUntil(DateTime date) {
    final now = DateTime.now();
    final difference = date.difference(now);

    if (difference.isNegative) return timeAgo(date);

    if (difference.inDays > 365) {
      final years = (difference.inDays / 365).floor();
      return 'in $years ${years == 1 ? 'year' : 'years'}';
    } else if (difference.inDays > 30) {
      final months = (difference.inDays / 30).floor();
      return 'in $months ${months == 1 ? 'month' : 'months'}';
    } else if (difference.inDays > 0) {
      if (difference.inDays == 1) return 'tomorrow';
      return 'in ${difference.inDays} days';
    } else if (difference.inHours > 0) {
      return 'in ${difference.inHours} ${difference.inHours == 1 ? 'hour' : 'hours'}';
    } else if (difference.inMinutes > 0) {
      return 'in ${difference.inMinutes} ${difference.inMinutes == 1 ? 'minute' : 'minutes'}';
    } else {
      return 'now';
    }
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Date Checks
  // ─────────────────────────────────────────────────────────────────────────

  /// Check if date is today
  static bool isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  /// Check if date is yesterday
  static bool isYesterday(DateTime date) {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return date.year == yesterday.year &&
        date.month == yesterday.month &&
        date.day == yesterday.day;
  }

  /// Check if date is tomorrow
  static bool isTomorrow(DateTime date) {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return date.year == tomorrow.year &&
        date.month == tomorrow.month &&
        date.day == tomorrow.day;
  }

  /// Check if two dates are the same day
  static bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Utility
  // ─────────────────────────────────────────────────────────────────────────

  /// Get start of day (midnight)
  static DateTime startOfDay(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  /// Get end of day (23:59:59.999)
  static DateTime endOfDay(DateTime date) =>
      DateTime(date.year, date.month, date.day, 23, 59, 59, 999);

  /// Get start of month
  static DateTime startOfMonth(DateTime date) =>
      DateTime(date.year, date.month);

  /// Get end of month
  static DateTime endOfMonth(DateTime date) =>
      DateTime(date.year, date.month + 1, 0, 23, 59, 59, 999);
}
