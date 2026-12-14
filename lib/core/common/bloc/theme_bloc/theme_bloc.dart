import 'package:flutter/material.dart';
import 'package:flutter_starter_app/core/common/bloc/theme_bloc/theme_event.dart';
import 'package:flutter_starter_app/core/common/bloc/theme_bloc/theme_state.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

class ThemeBloc extends HydratedBloc<ThemeEvent, ThemeState> {
  ThemeBloc() : super(const ThemeState()) {
    on<ChangeThemeModeEvent>((event, emit) {
      emit(state.copyWith(themeMode: event.themeMode));
    });

    on<ToggleHighContrastEvent>((event, emit) {
      emit(state.copyWith(useHighContrast: !state.useHighContrast));
    });
  }

  @override
  ThemeState? fromJson(Map<String, dynamic> json) {
    try {
      final modeIndex = json['themeMode'] as int? ?? ThemeMode.light.index;
      final useHighContrast = json['useHighContrast'] as bool? ?? false;
      return ThemeState(
        themeMode: ThemeMode.values[modeIndex],
        useHighContrast: useHighContrast,
      );
    } catch (_) {
      return const ThemeState();
    }
  }

  @override
  Map<String, dynamic>? toJson(ThemeState state) {
    return {
      'themeMode': state.themeMode.index,
      'useHighContrast': state.useHighContrast,
    };
  }
}
