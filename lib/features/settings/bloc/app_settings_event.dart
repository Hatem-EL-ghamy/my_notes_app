import 'package:equatable/equatable.dart';

abstract class AppSettingsEvent extends Equatable {
  const AppSettingsEvent();
  @override
  List<Object> get props => [];
}

class LoadAppSettings extends AppSettingsEvent {}

class ToggleTheme extends AppSettingsEvent {}

class ChangeLanguage extends AppSettingsEvent {
  final String languageCode;
  const ChangeLanguage(this.languageCode);
  @override
  List<Object> get props => [languageCode];
}