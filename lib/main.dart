import 'package:flutter/material.dart';
import 'package:tasky/core/services/preferences.dart';
import 'package:tasky/core/theme/theme_controller.dart';
import 'package:tasky/screens/main_Screens.dart';
import 'package:tasky/screens/welcomepage.dart';

import 'core/theme/dark_theme.dart';
import 'core/theme/light_theme.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await PreferencesManager().init();
themeController().init();

  final String? username = PreferencesManager().getString("username");
  runApp(MyApp(username: username));
}

// todo: done
class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.username});

  final String? username;

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeController.themeNotifier,
      builder: (context, ThemeMode themeMode, Widget? child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Tasky',
          theme: lightTheme,
          // darkTheme lightTheme
          darkTheme: darkTheme,
          themeMode: themeMode,

          home: username == null ? welcomePage() : Mainscreens(),
        );
      },
    );
  }
}
