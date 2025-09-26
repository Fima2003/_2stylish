import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../constants/app_styles.dart';

class InputField extends StatelessWidget {
  final String beforeIcon;
  final String placeholder;
  final bool isPassword;
  final bool showPassword;
  final bool isEmail;
  final TextEditingController controller;
  final VoidCallback? onChangeVisibility;
  final FocusNode? focusNode;
  final String? errorText;
  final ValueChanged<String>? onChanged;

  const InputField({
    super.key,
    required this.beforeIcon,
    required this.placeholder,
    required this.controller,
    this.isPassword = false,
    this.isEmail = false,
    this.showPassword = false,
    this.onChangeVisibility,
    this.focusNode,
    this.errorText,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      cursorColor: AppColors.accent,
      focusNode: focusNode,
      decoration: InputDecoration(
        prefixIcon: Padding(
          padding: const EdgeInsets.all(12.0),
          child: SizedBox(
            width: 24,
            height: 24,
            child: SvgPicture.asset(beforeIcon),
          ),
        ),
        hintText: placeholder,
        filled: true,
        fillColor: AppColors.lightGray,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16.0,
          horizontal: 11.0,
        ),
        hintStyle: AppTextStyles.p0.copyWith(
          fontWeight: FontWeight.w500,
          color: Color(0xFF676767),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide(color: AppColors.accent),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide(color: AppColors.gray),
        ),
        errorText: errorText,
        errorMaxLines: 3,
        suffixIcon: isPassword
            ? IconButton(
                icon: SvgPicture.asset(
                  showPassword
                      ? 'assets/icons/eye_closed.svg'
                      : 'assets/icons/eye.svg',
                ),
                onPressed: () {
                  final node = focusNode;
                  if (node != null && !node.hasFocus) {
                    final prev = node.canRequestFocus;
                    node.canRequestFocus = false;
                    onChangeVisibility?.call();
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      node.canRequestFocus = prev;
                    });
                  } else {
                    onChangeVisibility?.call();
                  }
                },
              )
            : null,
      ),
      obscureText: isPassword && !showPassword,
      controller: controller,
      keyboardType: isEmail ? TextInputType.emailAddress : TextInputType.text,
      onChanged: onChanged,
    );
  }
}
