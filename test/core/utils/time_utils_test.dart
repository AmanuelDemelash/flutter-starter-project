import 'package:flutter_starter_app/core/utils/time_utils.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('TimeUtils', () {
    group('formatDate', () {
      test('formats date correctly', () {
        final date = DateTime(2026, 2, 5);
        expect(TimeUtils.formatDate(date), 'Feb 5, 2026');
      });
    });

    group('isToday', () {
      test('returns true for today', () {
        final now = DateTime.now();
        expect(TimeUtils.isToday(now), true);
      });

      test('returns false for yesterday', () {
        final yesterday = DateTime.now().subtract(const Duration(days: 1));
        expect(TimeUtils.isToday(yesterday), false);
      });
    });

    group('isYesterday', () {
      test('returns true for yesterday', () {
        final yesterday = DateTime.now().subtract(const Duration(days: 1));
        expect(TimeUtils.isYesterday(yesterday), true);
      });

      test('returns false for today', () {
        final now = DateTime.now();
        expect(TimeUtils.isYesterday(now), false);
      });
    });

    group('timeAgo', () {
      test('returns "just now" for recent times', () {
        final now = DateTime.now();
        expect(TimeUtils.timeAgo(now), 'just now');
      });

      test('returns minutes ago', () {
        final fiveMinutesAgo = DateTime.now().subtract(
          const Duration(minutes: 5),
        );
        expect(TimeUtils.timeAgo(fiveMinutesAgo), '5 minutes ago');
      });

      test('returns hours ago', () {
        final twoHoursAgo = DateTime.now().subtract(const Duration(hours: 2));
        expect(TimeUtils.timeAgo(twoHoursAgo), '2 hours ago');
      });

      test('returns "yesterday" for one day ago', () {
        final yesterday = DateTime.now().subtract(const Duration(days: 1));
        expect(TimeUtils.timeAgo(yesterday), 'yesterday');
      });
    });

    group('parseIso8601', () {
      test('parses valid ISO 8601 string', () {
        const dateString = '2026-02-05T14:30:00Z';
        final result = TimeUtils.parseIso8601(dateString);
        expect(result, isNotNull);
        expect(result!.year, 2026);
        expect(result.month, 2);
        expect(result.day, 5);
      });

      test('returns null for invalid string', () {
        const dateString = 'invalid';
        final result = TimeUtils.parseIso8601(dateString);
        expect(result, isNull);
      });

      test('returns null for null input', () {
        final result = TimeUtils.parseIso8601(null);
        expect(result, isNull);
      });
    });
  });
}
