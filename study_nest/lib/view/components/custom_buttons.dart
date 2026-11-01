import 'package:flutter/material.dart';

class CustomButtons extends StatelessWidget {
  final Color buttonColor;
  final Color buttonTextColor;
  final String buttonText;
  final Color? borderColor;
  final IconData? icon;
  final bool isLoading;
  final String loadingText;
  final void Function()? onButtonTap;

  const CustomButtons({
    super.key,
    required this.buttonColor,
    required this.buttonTextColor,
    required this.buttonText,
    this.borderColor,
    this.icon,
    this.isLoading = false,
    this.loadingText = "Please wait...",
    this.onButtonTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      // Loading ke dauran dobara tap na ho
      onTap: isLoading ? null : onButtonTap,
      borderRadius: BorderRadius.circular(28),
      child: Container(
        height: 48,
        width: double.infinity,
        decoration: BoxDecoration(
          color: isLoading ? buttonColor.withValues(alpha: 0.7) : buttonColor,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: borderColor ?? Colors.transparent),
        ),
        child: Center(
          child: isLoading
              // Loading state: spinner + text
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 10,
                  children: [
                    SizedBox(
                      height: 16,
                      width: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: buttonTextColor,
                      ),
                    ),
                    Text(
                      loadingText,
                      style: TextStyle(
                        color: buttonTextColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                )
              // Normal state: (optional icon) + text
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 8,
                  children: [
                    if (icon != null) Icon(icon, size: 16, color: buttonTextColor),
                    Text(
                      buttonText,
                      style: TextStyle(
                        color: buttonTextColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
