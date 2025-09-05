import 'app_settings_event.dart';
import 'app_settings_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nooot_app/core/service/storage_service%20.dart';

 

class AppSettingsBloc extends Bloc<AppSettingsEvent, AppSettingsState> {
  AppSettingsBloc() : super(const AppSettingsState(isDarkMode: false, languageCode: 'en')) {
    on<LoadAppSettings>(_onLoadAppSettings);
    on<ToggleTheme>(_onToggleTheme);
    on<ChangeLanguage>(_onChangeLanguage);
  }

  void _onLoadAppSettings(LoadAppSettings event, Emitter<AppSettingsState> emit) async {
    try {
      final isDark = await StorageService.loadThemeMode();
      final language = await StorageService.loadLanguage();
      emit(state.copyWith(isDarkMode: isDark, languageCode: language));
    } catch (e) {
      print('Error loading app settings: $e');
    }
  }

  void _onToggleTheme(ToggleTheme event, Emitter<AppSettingsState> emit) async {
    try {
      final newTheme = !state.isDarkMode;
      await StorageService.saveThemeMode(newTheme);
      emit(state.copyWith(isDarkMode: newTheme));
    } catch (e) {
      print('Error toggling theme: $e');
    }
  }

  void _onChangeLanguage(ChangeLanguage event, Emitter<AppSettingsState> emit) async {
    try {
      await StorageService.saveLanguage(event.languageCode);
      emit(state.copyWith(languageCode: event.languageCode));
    } catch (e) {
      print('Error changing language: $e');
    }
  }
}