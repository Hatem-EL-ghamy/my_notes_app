import 'dart:convert';
import '../../features/notes/models/note.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _notesKey = 'notes_data';
  static const String _themeKey = 'theme_mode';
  static const String _languageKey = 'language_code';

  static Future<List<Note>> loadNotes() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final notesData = prefs.getString(_notesKey);
      
      if (notesData != null) {
        final List<dynamic> jsonList = json.decode(notesData);
        return jsonList.map((json) => Note.fromJson(json)).toList();
      }
      
      return [];
    } catch (e) {
      print('Error loading notes: $e');
      return [];
    }
  }

  static Future<void> saveNotes(List<Note> notes) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonList = notes.map((note) => note.toJson()).toList();
      await prefs.setString(_notesKey, json.encode(jsonList));
    } catch (e) {
      print('Error saving notes: $e');
    }
  }

  static Future<bool> loadThemeMode() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool(_themeKey) ?? false;
    } catch (e) {
      print('Error loading theme: $e');
      return false;
    }
  }

  static Future<void> saveThemeMode(bool isDark) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_themeKey, isDark);
    } catch (e) {
      print('Error saving theme: $e');
    }
  }

  static Future<String> loadLanguage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(_languageKey) ?? 'en'; // Default to English
    } catch (e) {
      print('Error loading language: $e');
      return 'en';
    }
  }

  static Future<void> saveLanguage(String languageCode) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_languageKey, languageCode);
    } catch (e) {
      print('Error saving language: $e');
    }
  }
}