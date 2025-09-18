//App-level configuration (Colors, TextStyles)import 'package:flutter/material.dart';
//import 'screens/home_screen.dart';
//import 'screens/login_screen.dart';
//import 'screens/splash_screen.dart';
import 'package:flutter/material.dart';
//import '../screens/auth/login/login_screen.dart';
import '../screens/splash/splash_screen.dart';

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Hospital Management System",
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        primaryColor: Colors.blue,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
        ),
        textTheme: TextTheme(
          bodyLarge: TextStyle(fontSize: 18, color: Colors.black),
          titleLarge: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
      ),
      //home: HomeScreen(),
      //home: LoginScreen(),
        home: SplashScreen(),
    );
  }
}
