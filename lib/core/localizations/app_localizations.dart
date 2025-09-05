import 'package:flutter/material.dart';

class AppLocalizations {
  final String languageCode;

  AppLocalizations(this.languageCode);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  Map<String, String> get _localizedStrings {
    return _localizations[languageCode] ?? _localizations['ar']!;
  }

  String get(String key) => _localizedStrings[key] ?? key;

  static const Map<String, Map<String, String>> _localizations = {
    'ar': {
      'appTitle': 'تطبيق النوتس',
      'myNotes': 'ملاحظاتي',
      'noNotes': 'لا توجد ملاحظات بعد',
      'addNote': 'اضغط على + لإضافة ملاحظة جديدة',
      'edit': 'تعديل',
      'delete': 'حذف',
      'deleteNote': 'حذف الملاحظة',
      'deleteConfirm': 'هل أنت متأكد من حذف هذه الملاحظة؟',
      'cancel': 'إلغاء',
      'editNote': 'تعديل الملاحظة',
      'newNote': 'ملاحظة جديدة',
      'save': 'حفظ',
      'noteTitle': 'عنوان الملاحظة...',
      'noteContent': 'اكتب ملاحظتك هنا...',
      'titleRequired': 'يرجى إدخال عنوان للملاحظة',
      'contentRequired': 'يرجى إدخال محتوى للملاحظة',
      'daysAgo': 'منذ {0} يوم',
      'hoursAgo': 'منذ {0} ساعة',
      'minutesAgo': 'منذ {0} دقيقة',
      'now': 'الآن',
      'settings': 'الإعدادات',
      'darkMode': 'الوضع المعتم',
      'language': 'اللغة',
      'arabic': 'العربية',
      'english': 'English',
      'noteSaved': 'تم حفظ الملاحظة',
      'noteUpdated': 'تم تحديث الملاحظة',
      'noteDeleted': 'تم حذف الملاحظة',
    },
    'en': {
      'appTitle': 'Notes App',
      'myNotes': 'My Notes',
      'noNotes': 'No notes yet',
      'addNote': 'Tap + to add a new note',
      'edit': 'Edit',
      'delete': 'Delete',
      'deleteNote': 'Delete Note',
      'deleteConfirm': 'Are you sure you want to delete this note?',
      'cancel': 'Cancel',
      'editNote': 'Edit Note',
      'newNote': 'New Note',
      'save': 'Save',
      'noteTitle': 'Note title...',
      'noteContent': 'Write your note here...',
      'titleRequired': 'Please enter a note title',
      'contentRequired': 'Please enter note content',
      'daysAgo': '{0} days ago',
      'hoursAgo': '{0} hours ago',
      'minutesAgo': '{0} minutes ago',
      'now': 'Now',
      'settings': 'Settings',
      'darkMode': 'Dark Mode',
      'language': 'Language',
      'arabic': 'العربية',
      'english': 'English',
      'noteSaved': 'Note saved',
      'noteUpdated': 'Note updated',
      'noteDeleted': 'Note deleted',
    },
  };
}
