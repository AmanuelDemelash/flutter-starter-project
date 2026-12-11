/// Loading Overlay Widget
///
/// A widget that shows a loading indicator over its child.
///
/// ## Usage:
/// ```dart
/// LoadingOverlay(
///   isLoading: _isSubmitting,
///   child: MyForm(),
/// )
///
/// // With custom indicator
/// LoadingOverlay(
///   isLoading: _isLoading,
///   loadingWidget: CircularProgressIndicator.adaptive(),
///   child: Content(),
/// )
/// ```
library;

import 'package:flutter/material.dart';

/// Widget that overlays a loading indicator on its child.
class LoadingOverlay extends StatelessWidget {
  const LoadingOverlay({
    super.key,
    required this.isLoading,
    required this.child,
    this.loadingWidget,
    this.color,
    this.opacity = 0.5,
  });

  /// Whether to show the loading overlay
  final bool isLoading;

  /// The child widget
  final Widget child;

  /// Optional custom loading widget
  final Widget? loadingWidget;

  /// Background color of overlay
  final Color? color;

  /// Opacity of the overlay background
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        if (isLoading)
          Positioned.fill(
            child: Container(
              color: (color ?? Colors.black).withValues(alpha: opacity),
              child: Center(
                child: loadingWidget ?? const CircularProgressIndicator(),
              ),
            ),
          ),
      ],
    );
  }
}

/// Simple loading indicator widget
class LoadingIndicator extends StatelessWidget {
  const LoadingIndicator({
    super.key,
    this.size = 24.0,
    this.strokeWidth = 2.0,
    this.color,
  });

  final double size;
  final double strokeWidth;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CircularProgressIndicator(
        strokeWidth: strokeWidth,
        valueColor: color != null ? AlwaysStoppedAnimation(color) : null,
      ),
    );
  }
}
