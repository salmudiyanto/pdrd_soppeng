import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final Color? backgroundColor, forgroundColor;
  final String title;
  final double width, height;
  final VoidCallback? onPressed;

  const CustomButton(
      {Key? key,
      required this.width,
      required this.height,
      this.forgroundColor = Colors.white,
      this.backgroundColor = const Color(0xFF07BAE7),
      required this.title,
      this.onPressed})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor: backgroundColor,
          primary: forgroundColor,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        onPressed: onPressed,
        child: Text(title,
            style: TextStyle(
                fontSize: 10,
                color: forgroundColor,
                fontWeight: FontWeight.w600)),
      ),
    );
  }
}
