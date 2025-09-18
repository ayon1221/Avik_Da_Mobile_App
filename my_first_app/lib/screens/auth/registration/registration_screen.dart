import 'package:flutter/material.dart';

import 'package:flutter/gestures.dart'; // 👈 এটা add করতে হবে
//import './login_screen.dart'; // 👈 তোমার project অনুযায়ী path দাও
import '../login/login_screen.dart'; // 👈 তোমার project অনুযায়ী path দাও

class RegistrationScreen extends StatefulWidget {
  //const LoginScreen({Key? key}) : super(key:key);
  @override
  State<RegistrationScreen> createState() {
    return _LoginScreenState();
  }
}

class _LoginScreenState extends State<RegistrationScreen> {
  //---------------- Variable Declare ----------------
  bool _obscureText = true; // Default: password hide

  String _errorPasswordMessage = ''; // initially empty
  List<String> _items = ["Designer", "Developer", "Full Stack Developer"];
  String _selectedValue = "Designer"; // default value
  final TextEditingController _FullNameController = new TextEditingController();
  //---------------- Function Creation ----------------
  void _LoginFuncton() {
    _validatePasswordInput();
    print("Password Is : $_FullNameController");
  }

  void _validatePasswordInput() {
    setState(() {
      if (_FullNameController.text.trim().isEmpty) {
        _errorPasswordMessage = 'Please enter your password';
      } else {
        _errorPasswordMessage = ''; // Clear message if input is valid
        print("Input value: ${_FullNameController.text}");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App background
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          //padding: const EdgeInsets.only(bottom: 50.0, left: 50.0, top: 50.0, right: 50.0),
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //---------------- Image ----------------
              Padding(
                padding: EdgeInsets.only(
                  bottom: 0.0,
                  left: 0.0,
                  top: 60.0,
                  right: 0.0,
                ),
                child: Center(
                  child: Container(
                    width: 370.0,
                    height: 370.0,
                    decoration: BoxDecoration(
                      /*borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(50.0),
                      ),*/
                      borderRadius: BorderRadius.all(Radius.circular(20.0)),
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: AssetImage('assets/images/docimage.png'),
                      ),
                    ),
                    /*
                    child: Image.asset(
                      'assets/images/docimage.png', // Change path as needed
                    ),
                    */
                  ),
                ),
              ),
              const SizedBox(height: 30),
              //---------------- Icon + Login Text ----------------
              Row(
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 10.0),
                    //child: Icon(Icons.add, size: 28, color: Colors.black87,),
                    child: Image.asset(
                      'assets/images/PlusIcon.png',
                      width: 30.0,
                      height: 30.0,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Registration',
                    style: TextStyle(
                      fontSize: 20.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30.0),

              //---------------- Profession TextField ----------------
              Padding(
                padding: EdgeInsets.only(left: 10.0, right: 10.0),
                child: DropdownButtonFormField<String>(
                  initialValue: _selectedValue, // ডিফল্ট ভ্যালু
                  decoration: InputDecoration(
                    labelText: "Select Profession",
                    //Label style when NOT focused
                    labelStyle: TextStyle(color: Color(0xFF2E7D32)),
                    //Label style when focused
                    floatingLabelStyle: TextStyle(
                      color: const Color(0xFF2E7D32),
                      fontWeight: FontWeight.bold,
                    ),
                    /*border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 10,
                    ),*/
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: BorderSide(
                        color: const Color(0xFF2E7D32),
                        width: 1.0,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: BorderSide(
                        color: const Color(0xFF2E7D32),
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
              ),
              const SizedBox(height: 20.0),
              //---------------- Full Name TextField ----------------
              Padding(
                padding: EdgeInsets.only(left: 10.0, right: 10.0),
                child: TextField(
                  controller: _FullNameController,
                  keyboardType: TextInputType.name,
                  onChanged: (value) {
                    setState(() {
                      if (value.trim().isNotEmpty) {
                        _errorPasswordMessage =
                            ''; // Clear message if input is valid
                      }
                    });
                  },
                  style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w300),
                  //obscureText: true,
                  //obscureText: _obscureText, // আগের false/true বাদ দিয়ে এটা দিন
                  decoration: InputDecoration(
                    labelText: 'Full Name',
                    //Label style when NOT focused
                    labelStyle: TextStyle(color: Color(0xFF2E7D32)),
                    //Label style when focused
                    floatingLabelStyle: TextStyle(
                      color: const Color(0xFF2E7D32),
                      fontWeight: FontWeight.bold,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: BorderSide(
                        color: const Color(0xFF2E7D32),
                        width: 1.0,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: const Color(0xFF2E7D32),
                        width: 1.0,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20.0),
              //---------------- Email TextField ----------------
              Padding(
                padding: EdgeInsets.only(left: 10.0, right: 10.0),
                child: TextField(
                  keyboardType: TextInputType.emailAddress,
                  style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w300,),
                  decoration: InputDecoration(
                    labelText: "Email",
                    //Label style when NOT focused
                    labelStyle: TextStyle(color: Color(0xFF2E7D32)),
                    //Label style when focused
                    floatingLabelStyle: TextStyle(
                      color: Color(0xFF2E7D32),
                      fontWeight: FontWeight.bold,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: BorderSide(
                        color: const Color(0xFF2E7D32),
                        width: 1.0,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: BorderSide(
                        color: Color(0xFF2E7D32),
                        width: 1.0,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20.0),
              //---------------- Phone No TextField ----------------
              Padding(
                padding: EdgeInsets.only(left: 10.0, right: 10.0),
                child: TextField(
                  keyboardType: TextInputType.phone,
                  style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w300,),
                  decoration: InputDecoration(
                    labelText: "Phone No",
                    //Label style when NOT focused
                    labelStyle: TextStyle(color: Color(0xFF2E7D32),),
                    //Label style when focused
                    floatingLabelStyle: TextStyle(
                      color: Color(0xFF2E7D32),
                      fontWeight: FontWeight.bold,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: BorderSide(
                        color: Color(0xFF2E7D32),
                        width: 1.0,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: BorderSide(
                        color: Color(0xFF2E7D32),
                        width: 1.0,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20.0),
              //---------------- Password TextField ----------------
              Padding(
                padding: EdgeInsets.only(left: 10.0, right: 10.0,),
                child: TextField(
                  //obscureText: true,
                  obscureText: _obscureText, // আগের false/true বাদ দিয়ে এটা দিন
                  style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w300,),
                  decoration: InputDecoration(
                    labelText: "Password",
                    //Label style when NOT focused
                    labelStyle: TextStyle(
                      color: Color(0xFF2E7D32),
                    ),
                    //Label style when focused
                    floatingLabelStyle: TextStyle(
                      color: Color(0xFF2E7D32),
                      fontWeight: FontWeight.bold,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: BorderSide(
                        color: Color(0xFF2E7D32),
                        width: 1.0,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: BorderSide(
                        color: Color(0xFF2E7D32),
                        width: 1.0,
                      ),
                    ),
                    suffixIcon: Padding(
                      padding: EdgeInsets.only(right: 10.0,),
                      child: IconButton(
                        onPressed: (){
                          print("Ram Ram");
                          setState((){
                            _obscureText = !_obscureText;
                          });
                        },
                        icon: Icon(
                          //Icons.visibility_off,
                          /*
                          if (_obscureText) {
                              iconData = Icons.visibility;
                            } else {
                              iconData = Icons.visibility_off;
                            }
                          */

                          /*
                          🔸 Icon() সরাসরি bool নেয় না।
                          🔸 তুমি ternary (? :) দিয়ে bool এর ওপর নির্ভর করে একটা আইকন পাস করো।
                          🔸 এটা runtime এ evaluate হয়।
                          */

                          /*
                          bool condition = _obscureText;
                          IconData icon = condition ? Icons.visibility : Icons.visibility_off;
                          print(icon); // এটি console এ icon এর constant মান print করবে
                          */
                          //Icons.visibility,
                          _obscureText ? Icons.visibility : Icons.visibility_off, 
                          size: 25.0,
                          color: const Color(0xFF2E7D32),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20.0,),
              if (_errorPasswordMessage.isNotEmpty)
                Padding(
                  padding: EdgeInsets.only(left: 10.0),
                  child: Text(
                    _errorPasswordMessage,
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              //---------------- Registration No ----------------
              Padding(
                padding: EdgeInsets.only(left: 10.0, right: 10.0, ),
                child: TextField(
                  style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w300,),
                  decoration: InputDecoration(
                    labelText: "Registration No.",
                    //Label style when NOT focused
                    labelStyle: TextStyle(color: Color(0xFF2E7D32),),
                    //Label style when focused
                    floatingLabelStyle: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2E7D32),),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: BorderSide(
                        color: Color(0xFF2E7D32),
                        width: 1.0,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: BorderSide(
                        color: Color(0xFF2E7D32),
                        width: 1.0,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              //---------------- Employee Name ----------------
              Padding(
                padding: EdgeInsets.only(left: 10.0, right: 10.0),
                child: TextField(
                  keyboardType: TextInputType.name,
                  style: TextStyle(fontSize: 16.0, color: Color(0xFF2E7D32),),
                  decoration: InputDecoration(
                    labelText: "Employee Name",
                    //Label style when NOT focused
                    labelStyle: TextStyle(color: Color(0xFF2E7D32),),
                    //Label style when focused
                    floatingLabelStyle: TextStyle(fontWeight: FontWeight.bold, color: const Color(0xFF2E7D32),),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0,),
                      borderSide: BorderSide(
                        color: Color(0xFF2E7D32),
                        width: 1.0,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: BorderSide(
                        color: Color(0xFF2E7D32),
                        width: 1.0,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20.0),
              //---------------- Work Experience ----------------
              Padding(
                padding: EdgeInsets.only(left: 10.0, right: 10.0,),
                child: TextField(
                  style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w300,),
                  decoration: InputDecoration(
                    labelText: "Work Experience",
                    //Label style when NOT focused
                    labelStyle: TextStyle(color: Color(0xFF2E7D32),),
                    //Label style when focused
                    floatingLabelStyle: TextStyle(
                      color: Color(0xFF2E7D32),
                      fontWeight: FontWeight.w300,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: BorderSide(color: Color(0xFF2E7D32), width: 1.0,),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: BorderSide(
                        color: Color(0xFF2E7D32),
                        width: 1.0,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20.0),
              //---------------- Registration Button ----------------
              Padding(
                padding: EdgeInsets.only(left: 10.0, right: 10.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _LoginFuncton,
                    child: Text('Registration'),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      backgroundColor: Color(0xFF2E7D32),
                      foregroundColor: Colors.white,
                      textStyle: TextStyle(
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              //---------------- Register Text ----------------
              Center(
                child: RichText(
                  text: TextSpan(
                    text: "Have an account? ",
                    style: TextStyle(color: Colors.black87, fontSize: 14.0),
                    children: [
                      TextSpan(
                        text: 'Login',
                        style: TextStyle(
                          color: Color(0xFF2E7D32),
                          fontWeight: FontWeight.bold,
                          fontSize: 14.0,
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
            ],
          ),
        ),
      ),
    );
  }
}
