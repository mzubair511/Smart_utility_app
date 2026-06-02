import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:smart_utility_app/Splash_screen/splash_screen.dart';

import "package:timezone/data/latest.dart" as tz;

import 'Todo_app/Notifcation/Todo_notification.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  tz.initializeTimeZones();
  await NotificationServices().initNotifications();

  runApp(const MyApp());
}
ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return
      ValueListenableBuilder(
          valueListenable: themeNotifier,
          builder: (context, ThemeMode currentMode,child)
          {
            return
              MaterialApp(
                debugShowCheckedModeBanner: false,
                themeMode: currentMode,
                theme: ThemeData(
                  brightness: Brightness.light,
                  primarySwatch: Colors.blue,
                ),

                darkTheme: ThemeData(
                  brightness: Brightness.dark,
                ),



                home:
                const SplashScreen(),
              );
          }
      );
  }
}
