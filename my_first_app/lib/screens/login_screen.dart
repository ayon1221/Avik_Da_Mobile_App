import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  //const LoginScreen({Key? key}) : super(key:key);
  @override
  State<LoginScreen> createState() {
    return _LoginScreenState();
  }
}



class _LoginScreenState extends State<LoginScreen> {
  //---------------- Variable Declare ----------------
    bool _obscureText = true; // Default: password hide
    String _errorEmailMessage = ''; // initially empty
    String _errorPasswordMessage = '';
    final TextEditingController _EmailIdController = new TextEditingController();
    final TextEditingController _PasswordController = new TextEditingController();
    //---------------- Function Creation ----------------
    void _LoginFuncton(){
      _validateEmailInput();
      _validatePasswordInput();
      print("Email Id Is :  $_EmailIdController");
      print("Password Is : $_PasswordController");
    }
    void _validateEmailInput() {
    setState(() {
      if (_EmailIdController.text.trim().isEmpty) {
        _errorEmailMessage = 'Please enter your email id';
      } else {
        _errorEmailMessage = ''; // Clear message if input is valid
        print("Input value: ${_EmailIdController.text}");
      }
    });
  }
  void _validatePasswordInput() {
    setState(() {
      if (_PasswordController.text.trim().isEmpty) {
        _errorPasswordMessage = 'Please enter your password';
      } else {
        _errorPasswordMessage = ''; // Clear message if input is valid
        print("Input value: ${_PasswordController.text}");
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App background
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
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
                  top: 15.0,
                  right: 0.0,
                ),
                child: Center(
                  child: Container(
                    width: 250.0,
                    height: 250.0,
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
                    child: Icon(Icons.login, size: 28, color: Colors.black87,),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Login',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              //---------------- Email TextField ----------------
              Padding(
                padding: EdgeInsets.only(left: 10.0, right: 10.0),
                child: TextField(
                  controller: _EmailIdController,
                  decoration: InputDecoration(
                    labelText: 'Email',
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
                        color: Color.fromARGB(255, 44, 97, 47),
                        width: 2.0,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: BorderSide(
                        color: const Color(0xFF2E7D32),
                        width: 2.0,
                      ),
                    ),
                    suffixIcon: Padding(
                      padding: EdgeInsets.only(right: 20.0,),
                      child: Icon(Icons.email, size: 30.0, color: const Color(0xFF2E7D32),),
                    ),
                  ),
                  keyboardType: TextInputType.emailAddress,
                ),
              ),
              if (_errorEmailMessage.isNotEmpty)
              Padding(
                padding: EdgeInsets.only(left: 10.0,),
                  child: Text(
                  _errorEmailMessage,
                  style: TextStyle(color: Colors.red),
                ), 
              ),
              const SizedBox(height: 20),

              //---------------- Password TextField ----------------
              Padding(
                padding: EdgeInsets.only(left: 10.0, right: 10.0),
                child: TextField(
                  controller: _PasswordController,
                  //obscureText: true,
                  obscureText: _obscureText, // আগের false/true বাদ দিয়ে এটা দিন
                  decoration: InputDecoration(
                    labelText: 'Password',
                    //Label style when NOT focused
                    labelStyle: TextStyle(
                      color: Color(0xFF2E7D32),
                    ),
                    //Label style when focused
                    floatingLabelStyle: TextStyle(
                      color: const Color(0xFF2E7D32),
                      fontWeight: FontWeight.bold,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: BorderSide(
                        color: const Color(0xFF2E7D32),
                        width: 2.0,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: const Color(0xFF2E7D32),
                        width: 2.0,
                      ),
                    ),
                    suffixIcon: Padding(
                      padding: EdgeInsets.only(right: 10.0),
                      child: IconButton(
                        onPressed: (){
                          print("Ram Ram");
                          setState(() {
                            _obscureText = !_obscureText; // 👁️ টগল করছে
                          });
                        },
                        icon:Icon(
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
                          _obscureText ? Icons.visibility : Icons.visibility_off,
                          size: 30.0, 
                          color: const Color(0xFF2E7D32),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              if(_errorPasswordMessage.isNotEmpty)
              Padding(
                padding: EdgeInsets.only(left: 10.0),
                child: Text(
                  _errorPasswordMessage,
                  style: TextStyle(color: Colors.red),
                ),
              ),
              const SizedBox(height: 30),

              //---------------- Login Button ----------------
              Padding(
                padding: EdgeInsets.only(left: 10.0, right: 10.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _LoginFuncton,
                    child: Text('Login 1'),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      backgroundColor:Color(0xFF2E7D32),
                      foregroundColor: Colors.white,
                      textStyle: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              //---------------- Register Text ----------------
              Center(
                child: RichText(
                  text: TextSpan(
                    text: "Don't have an account? ",
                    style: TextStyle(color: Colors.black87),
                    children: [
                      TextSpan(
                        text: 'Register',
                        style: TextStyle(
                          color: Color(0xFF2E7D32),
                          fontWeight: FontWeight.bold,
                        ),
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
