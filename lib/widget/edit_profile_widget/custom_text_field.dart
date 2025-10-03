import 'package:flutter/material.dart';

class TextFormeFieldStyle extends StatelessWidget {
  final String? hintText;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final double? width;
  final bool? isPassword;
  final TextEditingController? controller;
  final String? Function(String?)? validate;
  const TextFormeFieldStyle(
      {super.key,
      this.hintText,
      this.suffixIcon,
      this.width,
      this.isPassword,
      this.controller,
      this.validate, this.prefixIcon});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 261,
      height: 36,
      child: TextFormField(
        controller: controller,
        validator: validate,
        obscureText: isPassword ?? false,
        autofocus: false,
        decoration: InputDecoration(
            hintText: hintText ?? "",
            helperStyle: const TextStyle(
                fontSize: 12, color: Colors.black, fontWeight: FontWeight.w500),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.black, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.black, width: 1),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.red, width: 1),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.red, width: 1),
            ),
            filled: true,
            fillColor: const Color(0xffF7F8F9),
            suffixIcon: suffixIcon,
            prefixIcon:prefixIcon 
            ),
      ),
    );
  }
}
