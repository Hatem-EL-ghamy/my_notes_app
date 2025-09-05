import 'package:flutter/material.dart';
import '../bloc/app_settings_bloc.dart';
import '../bloc/app_settings_event.dart';
import '../bloc/app_settings_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nooot_app/core/localizations/app_localizations.dart';
 


class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final isRTL = localizations.languageCode == 'ar';
    
    return Directionality(
      textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text(localizations.get('settings')),
          leading: IconButton(
            icon: Icon(
              isRTL ? Icons.arrow_forward_ios : Icons.arrow_back_ios, 
              size: 20.sp
            ),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: BlocBuilder<AppSettingsBloc, AppSettingsState>(
          builder: (context, state) {
            return Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                children: [
                  Card(
                    child: Column(
                      children: [
                        SwitchListTile(
                          title: Text(
                            localizations.get('darkMode'),
                            style: TextStyle(fontSize: 16.sp),
                          ),
                          subtitle: Text(
                            state.isDarkMode ? 'On' : 'Off',
                            style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
                          ),
                          value: state.isDarkMode,
                          onChanged: (value) {
                            context.read<AppSettingsBloc>().add(ToggleTheme());
                          },
                          secondary: Icon(
                            state.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                          ),
                        ),
                        const Divider(),
                        ListTile(
                          title: Text(
                            localizations.get('language'),
                            style: TextStyle(fontSize: 16.sp),
                          ),
                          subtitle: Text(
                            state.languageCode == 'ar' 
                              ? localizations.get('arabic')
                              : localizations.get('english'),
                            style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
                          ),
                          leading: const Icon(Icons.language),
                          trailing: Icon(
                            isRTL ? Icons.arrow_back_ios : Icons.arrow_forward_ios, 
                            size: 16.sp
                          ),
                          onTap: () {
                            _showLanguageDialog(context, state.languageCode);
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  void _showLanguageDialog(BuildContext context, String currentLanguage) {
    final localizations = AppLocalizations.of(context);
    
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(localizations.get('language')),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RadioListTile<String>(
                title: Text(localizations.get('arabic')),
                value: 'ar',
                groupValue: currentLanguage,
                onChanged: (value) {
                  if (value != null) {
                    context.read<AppSettingsBloc>().add(ChangeLanguage(value));
                    Navigator.pop(context);
                  }
                },
              ),
              RadioListTile<String>(
                title: Text(localizations.get('english')),
                value: 'en',
                groupValue: currentLanguage,
                onChanged: (value) {
                  if (value != null) {
                    context.read<AppSettingsBloc>().add(ChangeLanguage(value));
                    Navigator.pop(context);
                  }
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              child: Text(localizations.get('cancel')),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        );
      },
    );
  }
}