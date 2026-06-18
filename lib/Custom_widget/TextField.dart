import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextField extends StatelessWidget {

  final TextEditingController controller;

  final String hint;

  final bool obscure;

  final TextInputType keyboardType;

  final List<TextInputFormatter>? inputFormatters;

  final Widget? prefixIcon;

  final Widget? suffixIcon;

  final int maxLines;

  final bool enabled;

  final VoidCallback? onTap;

  const CustomTextField({

    super.key,

    required this.controller,

    required this.hint,

    this.obscure = false,

    this.keyboardType = TextInputType.text,

    this.inputFormatters,

    this.prefixIcon,

    this.suffixIcon,

    this.maxLines = 1,

    this.enabled = true,

    this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);

    return TextField(

      controller: controller,

      obscureText: obscure,

      keyboardType: keyboardType,

      inputFormatters: inputFormatters,

      maxLines: obscure ? 1 : maxLines,

      enabled: enabled,

      onTap: onTap,

      style: TextStyle(
        color: theme.textTheme.bodyLarge?.color,
        fontSize: 15,
        fontWeight: FontWeight.w500,
      ),

      cursorColor: const Color(0xFFD4A537),

      decoration: InputDecoration(

        hintText: hint,

        hintStyle: TextStyle(
          color: theme.hintColor,
          fontSize: 14,
        ),

        prefixIcon: prefixIcon,

        suffixIcon: suffixIcon,

        filled: true,

        fillColor: theme.cardColor,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 18,
        ),

        border: OutlineInputBorder(

          borderRadius: BorderRadius.circular(16),

          borderSide: BorderSide.none,
        ),

        enabledBorder: OutlineInputBorder(

          borderRadius: BorderRadius.circular(16),

          borderSide: BorderSide.none,
        ),

        focusedBorder: OutlineInputBorder(

          borderRadius: BorderRadius.circular(16),

          borderSide: const BorderSide(
            color: Color(0xFFD4A537),
            width: 1.2,
          ),
        ),

        disabledBorder: OutlineInputBorder(

          borderRadius: BorderRadius.circular(16),

          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}