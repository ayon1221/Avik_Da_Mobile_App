import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String label;
  final TextInputType? keyboard;
  final bool obscureText;
  final Widget? suffixIcon;
  final double? fontSize;

  const CustomTextField({
    super.key,
    this.controller,
    required this.label,
    this.keyboard,
    this.obscureText = false,
    this.suffixIcon,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return TextField(
      controller: controller,
      keyboardType: keyboard,
      obscureText: obscureText,
      style: TextStyle(
        fontSize: fontSize ?? screenWidth * 0.04,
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
        suffixIcon: suffixIcon,
      ),
    );
  }
}
