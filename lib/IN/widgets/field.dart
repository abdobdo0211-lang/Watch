import 'package:flutter/material.dart';

class Field extends StatefulWidget {
  const Field({
    super.key,
    required this.name,
    this.isPassword = false,
    this.icon,
    this.textColor, // 👈 جديد
  });

  final String name;
  final bool isPassword;
  final IconData? icon;
  final Color? textColor; // 👈 جديد

  @override
  State<Field> createState() => _FieldState();
}

class _FieldState extends State<Field> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: widget.isPassword ? _obscureText : false,

      /// 👇 لون الكلام اللي المستخدم بيكتبه
      style: TextStyle(
        color: widget.textColor ?? Colors.black,
      ),

      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return '${widget.name} مطلوب';
        }
        return null;
      },

      decoration: InputDecoration(
        labelText: widget.name,
        labelStyle: TextStyle(
          color: widget.textColor?.withOpacity(0.7),
        ),

        prefixIcon:
            widget.icon != null ? Icon(widget.icon, color: widget.textColor) : null,

        suffixIcon: widget.isPassword
            ? IconButton(
                icon: Icon(
                  _obscureText
                      ? Icons.visibility_off
                      : Icons.visibility,
                  color: widget.textColor,
                ),
                onPressed: () {
                  setState(() {
                    _obscureText = !_obscureText;
                  });
                },
              )
            : null,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: widget.textColor ?? Colors.black,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 16,
        ),
      ),
    );
  }
}
