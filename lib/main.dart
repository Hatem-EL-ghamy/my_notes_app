import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'features/notes/bloc/notes_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/settings/bloc/app_settings_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nooot_app/features/notes/ui/notes_screen.dart';
import 'package:nooot_app/features/notes/bloc/notes_event.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:nooot_app/features/settings/bloc/app_settings_event.dart';
import 'package:nooot_app/features/settings/bloc/app_settings_state.dart';
import 'package:nooot_app/core/localizations/app_localizations_delegate.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(
                create: (context) => AppSettingsBloc()..add(LoadAppSettings())),
            BlocProvider(create: (context) => NotesBloc()..add(LoadNotes())),
          ],
          child: BlocBuilder<AppSettingsBloc, AppSettingsState>(
            builder: (context, settingsState) {
              return MaterialApp(
                title: 'Notes App',
                debugShowCheckedModeBanner: false,
                theme: ThemeData(
                  primarySwatch: Colors.blue,
                  brightness: Brightness.light,
                  useMaterial3: true,
                  appBarTheme: AppBarTheme(
                    backgroundColor: Colors.blue[600],
                    foregroundColor: Colors.white,
                    systemOverlayStyle: SystemUiOverlayStyle.light,
                  ),
                  cardTheme: CardTheme(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                darkTheme: ThemeData(
                  primarySwatch: Colors.blue,
                  brightness: Brightness.dark,
                  useMaterial3: true,
                  appBarTheme: AppBarTheme(
                    backgroundColor: Colors.grey[900],
                    foregroundColor: Colors.white,
                    systemOverlayStyle: SystemUiOverlayStyle.light,
                  ),
                  cardTheme: CardTheme(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                themeMode:
                    settingsState.isDarkMode ? ThemeMode.dark : ThemeMode.light,
                locale: Locale(settingsState.languageCode),
                localizationsDelegates: const [
                  AppLocalizationsDelegate(),
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                supportedLocales: const [
                  Locale('ar'),
                  Locale('en'),
                ],
                home: const NotesScreen(),
              );
            },
          ),
        );
      },
    );
  }
}
