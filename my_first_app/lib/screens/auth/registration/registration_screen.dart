import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import '../../../widgets/custom_input_field.dart';
import '../login/login_screen.dart';

class RegistrationScreen extends StatefulWidget {
  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  bool _obscureText = true;
  String _errorPasswordMessage = '';
  List<String> _items = ["Admin", "Doctor", "Technologist", "Nursing Stuff"];
  String _selectedValue = "Admin";

  // Controllers
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController registrationNoController = TextEditingController();
  final TextEditingController employeeNameController = TextEditingController();
  final TextEditingController workExpController = TextEditingController();

  void _submitForm() {
    print("===== Registration Form Data =====");
    print("Profession: $_selectedValue");
    print("Full Name: ${fullNameController.text}");
    print("Email: ${emailController.text}");
    print("Phone: ${phoneController.text}");
    print("Password: ${passwordController.text}");
    print("Registration No: ${registrationNoController.text}");
    print("Employee Name: ${employeeNameController.text}");
    print("Work Experience: ${workExpController.text}");
    print("=================================");
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    double fontSize(double size) => screenWidth * size / 400;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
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

                  // ---------------- Title ----------------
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
                        'Registration',
                        style: TextStyle(
                          fontSize: fontSize(20),
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: screenHeight * 0.03),

                  // ---------------- Profession ----------------
                  DropdownButtonFormField<String>(
                    //value: _selectedValue,
                    initialValue: _selectedValue,   // ✅ Use initialValue instead of value
                    decoration: InputDecoration(
                      labelText: "Select Profession",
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
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: const BorderSide(
                          color: Color(0xFF2E7D32),
                          width: 1.0,
                        ),
                      ),
                    ),
                    items: _items.map((item) {
                      return DropdownMenuItem<String>(
                        value: item,
                        child: Text(item),
                      );
                    }).toList(),
                    onChanged: (newValue) {
                      print("On Change Function Call");
                      setState(() {
                        _selectedValue = newValue!;
                      });
                    },
                  ),
                  SizedBox(height: screenHeight * 0.02),

                  // ---------------- Custom Fields ----------------
                  CustomTextField(controller: fullNameController, label: "Full Name"),
                  SizedBox(height: screenHeight * 0.02),

                  CustomTextField(controller: emailController, label: "Email", keyboard: TextInputType.emailAddress),
                  SizedBox(height: screenHeight * 0.02),

                  CustomTextField(controller: phoneController, label: "Phone No", keyboard: TextInputType.phone),
                  SizedBox(height: screenHeight * 0.02),

                  CustomTextField(
                    controller: passwordController,
                    label: "Password",
                    obscureText: _obscureText,
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          _obscureText = !_obscureText;
                        });
                      },
                      icon: Icon(
                        _obscureText ? Icons.visibility : Icons.visibility_off,
                        color: const Color(0xFF2E7D32),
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
                  SizedBox(height: screenHeight * 0.02),

                  CustomTextField(controller: registrationNoController, label: "Registration No."),
                  SizedBox(height: screenHeight * 0.02),

                  CustomTextField(controller: employeeNameController, label: "Employee Name", keyboard: TextInputType.name),
                  SizedBox(height: screenHeight * 0.02),

                  CustomTextField(controller: workExpController, label: "Work Experience"),
                  SizedBox(height: screenHeight * 0.03),

                  // ---------------- Button ----------------
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _submitForm,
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
                      child: const Text('Registration'),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.02),

                  // ---------------- Login Redirect ----------------
                  Center(
                    child: RichText(
                      text: TextSpan(
                        text: "Have an account? ",
                        style: TextStyle(
                            color: Colors.black87, fontSize: fontSize(14)),
                        children: [
                          TextSpan(
                            text: 'Login',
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
                                    builder: (context) => LoginScreen(),
                                  ),
                                );
                              },
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.02),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
























































/*
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import '../login/login_screen.dart';

class RegistrationScreen extends StatefulWidget {
  @override
  State<RegistrationScreen> createState() {
    return _RegistrationScreenState();
  }
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  bool _obscureText = true;
  String _errorPasswordMessage = '';
  List<String> _items = ["Designer", "Developer", "Full Stack Developer"];
  String _selectedValue = "Designer";
  final TextEditingController _FullNameController = TextEditingController();

  void _LoginFuncton() {
    _validatePasswordInput();
    print("Password Is : $_FullNameController");
  }

  void _validatePasswordInput() {
    setState(() {
      if (_FullNameController.text.trim().isEmpty) {
        _errorPasswordMessage = 'Please enter your password';
      } else {
        _errorPasswordMessage = '';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    double fontSize(double size) => screenWidth * size / 400;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(), // 👈 vertical scroll allowed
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

                  // ---------------- Icon + Text ----------------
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
                        'Registration',
                        style: TextStyle(
                          fontSize: fontSize(20),
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: screenHeight * 0.03),

                  // ---------------- Profession ----------------
                  DropdownButtonFormField<String>(
                    value: _selectedValue,
                    decoration: InputDecoration(
                      labelText: "Select Profession",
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
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: const BorderSide(
                          color: Color(0xFF2E7D32),
                          width: 1.0,
                        ),
                      ),
                    ),
                    items: _items.map((item) {
                      return DropdownMenuItem<String>(
                        value: item,
                        child: Text(item),
                      );
                    }).toList(),
                    onChanged: (newValue) {
                      setState(() {
                        _selectedValue = newValue!;
                      });
                    },
                  ),
                  SizedBox(height: screenHeight * 0.02),

                  // ---------------- Full Name ----------------
                  _buildTextField(
                      controller: _FullNameController,
                      label: "Full Name",
                      screenWidth: screenWidth),
                  SizedBox(height: screenHeight * 0.02),

                  // ---------------- Email ----------------
                  _buildTextField(
                      label: "Email",
                      keyboard: TextInputType.emailAddress,
                      screenWidth: screenWidth),
                  SizedBox(height: screenHeight * 0.02),

                  // ---------------- Phone No ----------------
                  _buildTextField(
                      label: "Phone No",
                      keyboard: TextInputType.phone,
                      screenWidth: screenWidth),
                  SizedBox(height: screenHeight * 0.02),

                  // ---------------- Password ----------------
                  TextField(
                    obscureText: _obscureText,
                    style: TextStyle(
                        fontSize: fontSize(16), fontWeight: FontWeight.w300),
                    decoration: InputDecoration(
                      labelText: "Password",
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
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: const BorderSide(
                          color: Color(0xFF2E7D32),
                          width: 1.0,
                        ),
                      ),
                      suffixIcon: IconButton(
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
                  if (_errorPasswordMessage.isNotEmpty)
                    Padding(
                      padding: EdgeInsets.only(left: screenWidth * 0.02),
                      child: Text(
                        _errorPasswordMessage,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  SizedBox(height: screenHeight * 0.02),

                  // ---------------- Registration No ----------------
                  _buildTextField(
                      label: "Registration No.", screenWidth: screenWidth),
                  SizedBox(height: screenHeight * 0.02),

                  // ---------------- Employee Name ----------------
                  _buildTextField(
                      label: "Employee Name",
                      keyboard: TextInputType.name,
                      screenWidth: screenWidth),
                  SizedBox(height: screenHeight * 0.02),

                  // ---------------- Work Experience ----------------
                  _buildTextField(
                      label: "Work Experience", screenWidth: screenWidth),
                  SizedBox(height: screenHeight * 0.03),

                  // ---------------- Registration Button ----------------
                  SizedBox(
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
                      child: const Text('Registration'),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.02),

                  // ---------------- Login Redirect ----------------
                  Center(
                    child: RichText(
                      text: TextSpan(
                        text: "Have an account? ",
                        style: TextStyle(
                            color: Colors.black87, fontSize: fontSize(14)),
                        children: [
                          TextSpan(
                            text: 'Login',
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
                                    builder: (context) => LoginScreen(),
                                  ),
                                );
                              },
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.02),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    TextEditingController? controller,
    String? label,
    TextInputType? keyboard,
    required double screenWidth,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboard,
      style: TextStyle(
        fontSize: screenWidth * 0.04,
        fontWeight: FontWeight.w300,
      ),
      decoration: InputDecoration(
        labelText: label,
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
          borderRadius: BorderRadius.circular(10.0),
          borderSide: const BorderSide(
            color: Color(0xFF2E7D32),
            width: 1.0,
          ),
        ),
      ),
    );
  }
}
*/