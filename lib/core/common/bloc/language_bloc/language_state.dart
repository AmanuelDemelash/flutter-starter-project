import 'dart:ui';
import 'package:equatable/equatable.dart';

class LanguageState extends Equatable {
  const LanguageState(this.locale);

  final Locale locale;

  bool get isAmharic => locale.languageCode == 'am';
  bool get isEnglish => locale.languageCode == 'en';

  @override
  List<Object?> get props => [locale];
}
