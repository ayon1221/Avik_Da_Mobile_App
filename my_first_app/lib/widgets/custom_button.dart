import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;              // বাটনের টেক্সট
  final VoidCallback onPressed;   // বাটনে চাপ দিলে কী হবে
  final Color backgroundColor;    // বাটনের রঙ
  final Color textColor;          // টেক্সটের রঙ
  final double borderRadius;      // বর্ডার রেডিয়াস
  final double fontSize;          // ফন্ট সাইজ
  final double verticalPadding;   // height control
  final double horizontalPadding; // width control

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor = const Color(0xFF2E7D32),
    this.textColor = Colors.white,
    this.borderRadius = 12.0,
    this.fontSize = 16.0,
    this.verticalPadding = 16.0,
    this.horizontalPadding = 24.0,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        padding: EdgeInsets.symmetric(
          vertical: verticalPadding,
          horizontal: horizontalPadding,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
