import 'package:equatable/equatable.dart';

class AppSettingsState extends Equatable {
  final bool isDarkMode;
  final String languageCode;

  const AppSettingsState({
    required this.isDarkMode,
    required this.languageCode,
  });

  AppSettingsState copyWith({
    bool? isDarkMode,
    String? languageCode,
  }) {
    return AppSettingsState(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      languageCode: languageCode ?? this.languageCode,
    );
  }

  @override
  List<Object> get props => [isDarkMode, languageCode];
}