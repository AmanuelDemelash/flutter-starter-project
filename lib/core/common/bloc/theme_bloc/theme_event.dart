import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class ThemeEvent extends Equatable {
  const ThemeEvent();

  @override
  List<Object?> get props => [];
}

/// Changes the active [ThemeMode] (system, light, or dark).
class ChangeThemeModeEvent extends ThemeEvent {
  const ChangeThemeModeEvent(this.themeMode);
  final ThemeMode themeMode;

  @override
  List<Object?> get props => [themeMode];
}

/// Toggles high-contrast mode variant from [AppTheme].
class ToggleHighContrastEvent extends ThemeEvent {
  const ToggleHighContrastEvent();
}
