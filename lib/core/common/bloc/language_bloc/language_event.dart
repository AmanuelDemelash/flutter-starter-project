import 'dart:ui';
import 'package:equatable/equatable.dart';

sealed class LanguageEvent extends Equatable {
  const LanguageEvent();

  @override
  List<Object?> get props => [];
}

/// Change language to a specific locale
class ChangeLanguageEvent extends LanguageEvent {
  const ChangeLanguageEvent(this.locale);
  final Locale locale;

  @override
  List<Object?> get props => [locale];
}

/// Toggle language between English ('en') and Amharic ('am')
class ToggleLanguageEvent extends LanguageEvent {
  const ToggleLanguageEvent();
}
