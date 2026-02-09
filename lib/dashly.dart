import 'package:dashly/screens/auth/auth_screen.dart';
import 'package:dashly/screens/dashboard/dashboard_screen.dart';
import 'package:dashly/screens/splash/splash_screen.dart';

import 'package:dashly/widgets/theme_widget/dark_theme.dart';
import 'package:dashly/widgets/theme_widget/light_theme.dart';
import 'package:flutter/material.dart';

class Dashly extends StatefulWidget {
  const Dashly({super.key});

  @override
  State<Dashly> createState() => _DashlyState();
}

class _DashlyState extends State<Dashly> {
  bool isDarkMode = false; // optional: can toggle dynamically

  void toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.system,
      home: SplashScreen(),
      routes: {
        'AuthScreen': (context) => AuthScreen(),
        'Dashboard': (context) => Dashboard(),
      },
    );
  }
}
