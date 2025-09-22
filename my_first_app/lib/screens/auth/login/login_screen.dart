import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import '../registration/registration_screen.dart';
import '../../home/home_screen.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() {
    return _LoginScreenState();
  }
}

class _LoginScreenState extends State<LoginScreen> {
  bool _obscureText = true;
  String _errorEmailMessage = '';
  String _errorPasswordMessage = '';
  final TextEditingController _EmailIdController = TextEditingController();
  final TextEditingController _PasswordController = TextEditingController();

  void _LoginFuncton() {
    _validateEmailInput();
    _validatePasswordInput();

    String email = _EmailIdController.text.trim();
    String password = _PasswordController.text.trim();

    if (email == "1" && password == "1") {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Invalid Email or Password")),
      );
    }
  }

  void _validateEmailInput() {
    setState(() {
      if (_EmailIdController.text.trim().isEmpty) {
        _errorEmailMessage = 'Please enter your email id';
      } else {
        _errorEmailMessage = '';
      }
    });
  }

  void _validatePasswordInput() {
    setState(() {
      if (_PasswordController.text.trim().isEmpty) {
        _errorPasswordMessage = 'Please enter your password';
      } else {
        _errorPasswordMessage = '';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Screen dimension
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Dynamic font size (scales automatically)
    double fontSize(double size) => screenWidth * size / 400;

    return Scaffold(
      backgroundColor: Colors.white,
      body: GestureDetector(
        onTap: (){
          return FocusScope.of(context).unfocus();
        },
        child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            //physics: const NeverScrollableScrollPhysics(), // 👈 no scroll
            physics: const BouncingScrollPhysics(), // 👈 iOS-style scroll
            child: Padding(
              padding: EdgeInsets.all(screenWidth * 0.05),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ---------------- Image ----------------
                  Center(
                    child: Container(
                      width: screenWidth * 0.8,
                      height: screenHeight * 0.4,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20.0),
                        image: const DecorationImage(
                          fit: BoxFit.cover,
                          image: AssetImage('assets/images/docimage.png'),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.03),

                  // ---------------- Icon + Login Text ----------------
                  Row(
                    children: [
                      Image.asset(
                        'assets/images/PlusIcon.png',
                        width: screenWidth * 0.08,
                        height: screenWidth * 0.08,
                        fit: BoxFit.cover,
                      ),
                      SizedBox(width: screenWidth * 0.02),
                      Text(
                        'Login',
                        style: TextStyle(
                          fontSize: fontSize(20),
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: screenHeight * 0.03),

                  // ---------------- Email TextField ----------------
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.02),
                    child: TextField(
                      onChanged: (value) {
                        setState(() {
                          if (value.trim().isNotEmpty) {
                            _errorEmailMessage = '';
                          }
                        });
                      },
                      style: TextStyle(
                          fontSize: fontSize(16),
                          fontWeight: FontWeight.w300),
                      controller: _EmailIdController,
                      decoration: InputDecoration(
                        labelText: 'Email',
                        labelStyle: const TextStyle(color: Color(0xFF2E7D32)),
                        floatingLabelStyle: const TextStyle(
                          color: Color(0xFF2E7D32),
                          fontWeight: FontWeight.bold,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.0),
                          borderSide: const BorderSide(
                            color: Color.fromARGB(255, 44, 97, 47),
                            width: 1.0,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.0),
                          borderSide: const BorderSide(
                            color: Color(0xFF2E7D32),
                            width: 1.0,
                          ),
                        ),
                        suffixIcon: Padding(
                          padding: EdgeInsets.only(right: screenWidth * 0.04),
                          child: const Icon(
                            Icons.email,
                            size: 25.0,
                            color: Color(0xFF2E7D32),
                          ),
                        ),
                      ),
                      keyboardType: TextInputType.emailAddress,
                    ),
                  ),
                  if (_errorEmailMessage.isNotEmpty)
                    Padding(
                      padding: EdgeInsets.only(left: screenWidth * 0.02),
                      child: Text(
                        _errorEmailMessage,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  SizedBox(height: screenHeight * 0.02),

                  // ---------------- Password TextField ----------------
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.02),
                    child: TextField(
                      controller: _PasswordController,
                      onChanged: (value) {
                        setState(() {
                          if (value.trim().isNotEmpty) {
                            _errorPasswordMessage = '';
                          }
                        });
                      },
                      style: TextStyle(
                          fontSize: fontSize(16),
                          fontWeight: FontWeight.w300),
                      obscureText: _obscureText,
                      decoration: InputDecoration(
                        labelText: 'Password',
                        labelStyle: const TextStyle(color: Color(0xFF2E7D32)),
                        floatingLabelStyle: const TextStyle(
                          color: Color(0xFF2E7D32),
                          fontWeight: FontWeight.bold,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.0),
                          borderSide: const BorderSide(
                            color: Color(0xFF2E7D32),
                            width: 1.0,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                            color: Color(0xFF2E7D32),
                            width: 1.0,
                          ),
                        ),
                        suffixIcon: Padding(
                          padding: EdgeInsets.only(right: screenWidth * 0.02),
                          child: IconButton(
                            onPressed: () {
                              setState(() {
                                _obscureText = !_obscureText;
                              });
                            },
                            icon: Icon(
                              _obscureText
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              size: 25.0,
                              color: const Color(0xFF2E7D32),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (_errorPasswordMessage.isNotEmpty)
                    Padding(
                      padding: EdgeInsets.only(left: screenWidth * 0.02),
                      child: Text(
                        _errorPasswordMessage,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  SizedBox(height: screenHeight * 0.03),

                  // ---------------- Login Button ----------------
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.02),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _LoginFuncton,
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(
                              vertical: screenHeight * 0.02),
                          backgroundColor: const Color(0xFF2E7D32),
                          foregroundColor: Colors.white,
                          textStyle: TextStyle(
                            fontSize: fontSize(18),
                            fontWeight: FontWeight.bold,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                        child: const Text('Login'),
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.02),

                  // ---------------- Register Text ----------------
                  Center(
                    child: RichText(
                      text: TextSpan(
                        text: "Don't have an account? ",
                        style: TextStyle(
                            color: Colors.black87, fontSize: fontSize(14)),
                        children: [
                          TextSpan(
                            text: 'Register',
                            style: TextStyle(
                              color: const Color(0xFF2E7D32),
                              fontWeight: FontWeight.bold,
                              fontSize: fontSize(14),
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) {
                                      return RegistrationScreen();
                                    },
                                  ),
                                );
                              },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      ),
    );
  }
}
