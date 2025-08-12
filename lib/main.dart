import 'package:flutter/material.dart';
import 'splash_screen.dart';
import 'auth_screen.dart';
import 'dashboard_screen.dart';
import 'add_transaction.dart';
import 'scholarship_screen.dart';
import 'jobs_screen.dart';
import 'settings_screen.dart';
import 'about_screen.dart';

void main() {
  runApp(EduFinanceApp());
}

class EduFinanceApp extends StatefulWidget {
  @override
  _EduFinanceAppState createState() => _EduFinanceAppState();
}

class _EduFinanceAppState extends State<EduFinanceApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void toggleTheme(bool isDark) {
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EduFinance',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.teal,
      ),
      themeMode: _themeMode,
      initialRoute: SplashScreen.routeName,
      routes: {
        SplashScreen.routeName: (ctx) => SplashScreen(),
        AuthScreen.routeName: (ctx) => AuthScreen(),
        DashboardScreen.routeName: (ctx) => DashboardScreen(onToggleTheme: toggleTheme),
        AddTransactionScreen.routeName: (ctx) => AddTransactionScreen(),
        ScholarshipScreen.routeName: (ctx) => ScholarshipScreen(),
        JobsScreen.routeName: (ctx) => JobsScreen(),
        SettingsScreen.routeName: (ctx) => SettingsScreen(onToggleTheme: toggleTheme),
        AboutScreen.routeName: (ctx) => AboutScreen(),
     },
);
}
}