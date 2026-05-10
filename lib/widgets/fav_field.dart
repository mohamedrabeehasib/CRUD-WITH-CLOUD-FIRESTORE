import 'package:firestore/cores.dart';
import 'package:flutter/material.dart';

class FavField extends StatelessWidget {
  const FavField({
    super.key,
    required this.hint,
    required this.prefix,
    this.obscure,
    this.controller,
    this.validator,
    this.suffixIcon,
  });
  final String hint;
  final String prefix;
  final bool? obscure;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final Widget? suffixIcon;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obscure ?? false,
      controller: controller,
      validator: validator,
      style: abeezee.copyWith(fontSize: 16),
      decoration: InputDecoration(
        suffixIcon: suffixIcon,
        hintText: hint,
        hintStyle: abeezee.copyWith(fontSize: 17, color: grey),
        prefixIcon: Image.asset(prefix, scale: 26),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: light),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: pink),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: light),
        ),
      ),
    );
  }
}
