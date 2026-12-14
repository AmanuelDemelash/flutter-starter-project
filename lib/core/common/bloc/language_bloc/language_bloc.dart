import 'dart:ui';
import 'package:flutter_starter_app/core/common/bloc/language_bloc/language_event.dart';
import 'package:flutter_starter_app/core/common/bloc/language_bloc/language_state.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

class LanguageBloc extends HydratedBloc<LanguageEvent, LanguageState> {
  LanguageBloc() : super(const LanguageState(Locale('en'))) {
    on<ChangeLanguageEvent>((event, emit) {
      emit(LanguageState(event.locale));
    });

    on<ToggleLanguageEvent>((event, emit) {
      final nextLocale = state.locale.languageCode == 'en'
          ? const Locale('am')
          : const Locale('en');
      emit(LanguageState(nextLocale));
    });
  }

  @override
  LanguageState? fromJson(Map<String, dynamic> json) {
    try {
      final languageCode = json['languageCode'] as String? ?? 'en';
      return LanguageState(Locale(languageCode));
    } catch (_) {
      return const LanguageState(Locale('en'));
    }
  }

  @override
  Map<String, dynamic>? toJson(LanguageState state) {
    return {'languageCode': state.locale.languageCode};
  }
}
