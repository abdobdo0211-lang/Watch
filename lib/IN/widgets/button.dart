import 'package:flutter/material.dart';

class Button extends StatelessWidget {
   Button({
    super.key,
    required this.name,
    required this.color,
    this.borderColor,
    this.textColor = Colors.white,
    this.onTap,
  });

  final String name;
  final Color color;
  final Color? borderColor;
  final Color textColor;
  final VoidCallback? onTap;

  

 

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 48,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8),
          border: borderColor != null ? Border.all(color: borderColor!) : null,
        ),
        alignment: Alignment.center,
        child: Text(
          name,
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
