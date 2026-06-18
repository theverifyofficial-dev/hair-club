import 'package:flutter/material.dart';
import 'package:hair_club/Utilites/App_Color.dart';

class CustomButton extends StatelessWidget {

  final String text;
  final VoidCallback onTap;

  final bool isLoading;
  final double height;
  final double borderRadius;
  final EdgeInsetsGeometry? margin;

  const CustomButton({
    super.key,
    required this.text,
    required this.onTap,
    this.isLoading = false,
    this.height = 58,
    this.borderRadius = 16,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);

    return Container(

      margin: margin,

      child: Material(

        color: Colors.transparent,

        child: InkWell(

          onTap: isLoading ? null : onTap,

          borderRadius:
          BorderRadius.circular(borderRadius),

          child: AnimatedContainer(

            duration: const Duration(milliseconds: 200),

            height: height,
            width: double.infinity,

            decoration: BoxDecoration(

              gradient: const LinearGradient(
                colors: [
                  Color(0xFFD4A537),
                  Color(0xFFE6C15A),
                ],
              ),

              borderRadius:
              BorderRadius.circular(borderRadius),

              boxShadow: [

                BoxShadow(
                  color: AppColors.primary
                      .withOpacity(0.25),

                  blurRadius: 12,
                  offset: const Offset(0, 5),
                ),
              ],
            ),

            child: Center(

              child: isLoading

                  ? SizedBox(

                height: 24,
                width: 24,

                child: CircularProgressIndicator(

                  strokeWidth: 2.5,

                  valueColor:
                  AlwaysStoppedAnimation<Color>(

                    theme.brightness == Brightness.dark
                        ? Colors.black
                        : Colors.black,
                  ),
                ),
              )

                  : Text(

                text,

                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  letterSpacing: 0.3,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}