/// Debounce Utility
///
/// Debounces function calls to prevent excessive execution.
/// Useful for search inputs, button taps, etc.
///
/// ## Usage:
/// ```dart
/// // Create a debouncer
/// final debouncer = Debouncer(milliseconds: 500);
///
/// // In a search field
/// TextField(
///   onChanged: (value) {
///     debouncer.run(() {
///       // This will only execute 500ms after user stops typing
///       performSearch(value);
///     });
///   },
/// )
///
/// // Cancel pending debounce
/// debouncer.cancel();
///
/// // Dispose when done
/// debouncer.dispose();
/// ```
///
/// ## Throttle Usage:
/// ```dart
/// final throttler = Throttler(milliseconds: 1000);
///
/// // Button that can only be pressed once per second
/// ElevatedButton(
///   onPressed: () {
///     throttler.run(() => submitForm());
///   },
///   child: Text('Submit'),
/// )
/// ```
library;

import 'dart:async';

/// Debouncer delays execution until no calls have been made for [duration].
class Debouncer {
  Debouncer({int milliseconds = 300})
      : _duration = Duration(milliseconds: milliseconds);

  final Duration _duration;
  Timer? _timer;

  /// Run the action after the debounce delay.
  /// Cancels any pending action.
  void run(void Function() action) {
    cancel();
    _timer = Timer(_duration, action);
  }

  /// Cancel any pending debounced action.
  void cancel() {
    _timer?.cancel();
    _timer = null;
  }

  /// Whether there's a pending action.
  bool get isPending => _timer?.isActive ?? false;

  /// Dispose the debouncer.
  void dispose() {
    cancel();
  }
}

/// Throttler limits execution to once per [duration].
class Throttler {
  Throttler({int milliseconds = 300})
      : _duration = Duration(milliseconds: milliseconds);

  final Duration _duration;
  DateTime? _lastExecutionTime;

  /// Run the action if enough time has passed since last execution.
  void run(void Function() action) {
    final now = DateTime.now();

    if (_lastExecutionTime == null ||
        now.difference(_lastExecutionTime!) >= _duration) {
      _lastExecutionTime = now;
      action();
    }
  }

  /// Reset the throttler, allowing immediate execution.
  void reset() {
    _lastExecutionTime = null;
  }
}

/// Extension for easy debounce on functions.
extension DebouncedFunction on void Function() {
  /// Create a debounced version of this function.
  Debouncer debounced({int milliseconds = 300}) {
    final debouncer = Debouncer(milliseconds: milliseconds);
    return debouncer;
  }
}
