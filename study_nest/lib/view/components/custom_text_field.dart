import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final String? hintText;
  final String? errorText;
  final IconData? suffixIcon;
  final void Function()? onSuffixTap;
  final bool showBorder;
  final bool isNumberInput;
  final bool? isObscure;
  final int maxLines;
  final Color? fillColor;
  final double borderRadius;
  final TextEditingController? textFieldController;

  const CustomTextField({
    super.key,
    this.hintText,
    this.errorText,
    this.suffixIcon,
    this.onSuffixTap,
    this.isObscure,
    this.showBorder = true,
    this.isNumberInput = false,
    this.maxLines = 1,
    this.fillColor,
    this.borderRadius = 10,
    this.textFieldController,
  });

  // Teeno borders ek hi function se (code repeat nahi hota)
  OutlineInputBorder _border({Color? color}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(borderRadius),
      borderSide: BorderSide(
        color: color ?? (showBorder ? AppColors.borderColor : Colors.transparent),
        width: 1.5,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: textFieldController,
      keyboardType: isNumberInput
          ? TextInputType.number
          : (maxLines > 1 ? TextInputType.multiline : TextInputType.text),
      obscureText: isObscure ?? false,
      maxLines: maxLines,
      style: TextStyle(fontSize: 13, color: AppColors.blackColor),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(fontSize: 13, color: AppColors.greyColor),
        errorText: errorText,
        filled: fillColor != null,
        fillColor: fillColor,
        contentPadding: EdgeInsets.symmetric(horizontal: 18, vertical: 14),

        // Suffix icon sirf tab dikhao jab di gayi ho
        suffixIcon: suffixIcon == null
            ? null
            : InkWell(
                onTap: onSuffixTap,
                child: Icon(suffixIcon, size: 18, color: AppColors.purpleColor),
              ),

        enabledBorder: _border(),
        focusedBorder: _border(),
        border: _border(),
        errorBorder: _border(color: Colors.red),
        focusedErrorBorder: _border(color: Colors.red),
      ),
    );
  }
}
