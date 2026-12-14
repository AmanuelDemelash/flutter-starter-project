import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class ThemeState extends Equatable {
  const ThemeState({
    this.themeMode = ThemeMode.light,
    this.useHighContrast = false,
  });

  final ThemeMode themeMode;
  final bool useHighContrast;

  bool get isSystem => themeMode == ThemeMode.system;
  bool get isLight => themeMode == ThemeMode.light;
  bool get isDark => themeMode == ThemeMode.dark;

  ThemeState copyWith({ThemeMode? themeMode, bool? useHighContrast}) {
    return ThemeState(
      themeMode: themeMode ?? this.themeMode,
      useHighContrast: useHighContrast ?? this.useHighContrast,
    );
  }

  @override
  List<Object?> get props => [themeMode, useHighContrast];
}
