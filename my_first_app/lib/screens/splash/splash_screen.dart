import 'package:flutter/material.dart';
import 'dart:async';
//import './login_screen.dart';
import '../auth/login/login_screen.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
     @override
void initState(){
  super.initState();
  Timer(
    Duration(seconds: 2), 
    (){
      print("2 second pore kaj korbe!");
      // এখানে তুমি Navigator.pushReplacement দিয়ে অন্য পেজে নিয়ে যেতে পারো
      Navigator.pushReplacement(
        context, 
        MaterialPageRoute(
          builder: (context){
            return LoginScreen();
          }
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size; // screen size
    final width = size.width;
    final height = size.height;

 
    return Scaffold(
      body: Stack(
        children: [
          // উপরের বাম দিকের নীল glow circle
          Positioned(
            top: -height * 0.04, // -33 → height অনুযায়ী
            left: -width * 0.25, // -100 → width অনুযায়ী
            child: Container(
              width: width * 0.45,   // 216px এর সমতুল্য
              height: width * 0.45,  // square রাখতে width ব্যবহার করলাম
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    //color: const Color(0xB861CEFF).withOpacity(0.6),
                    color: const Color(0xB800C086).withOpacity(0.6),
                    //color: const Color(0xFF00C086),
                    blurRadius: width * 0.55,  // glow responsive
                    spreadRadius: width * 0.1,
                  ),
                ],
              ),
            ),
          ),

          // নিচের ডান দিকের সবুজ glow circle
          Positioned(
            top: height * 0.65,  // 649px → height অনুপাতে
            left: width * 0.55,  // 202px → width অনুপাতে
            child: Container(
              width: width * 0.45,
              height: width * 0.45,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF0EBE7E).withOpacity(0.4),
                    blurRadius: width * 0.55,
                    spreadRadius: width * 0.1,
                  ),
                ],
              ),
            ),
          ),

          // মাঝখানের লোগো + টেক্সট
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.medical_services_outlined,
                  color: const Color(0xFF00C086),
                  size: width * 0.2, // screen width অনুযায়ী icon size
                ),
                SizedBox(height: height * 0.02),
                Text(
                  "LOGO HERE",
                  style: TextStyle(
                    fontSize: width * 0.05,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
